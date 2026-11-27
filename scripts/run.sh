#!/usr/bin/env bash
# Run the pollinations-bedtime-story skill for one idea.
# Usage: scripts/run.sh "<idea>" [out-dir] [age]
# Requires: polli CLI, logged in (polli auth login).
set -euo pipefail

IDEA="${1:?Usage: run.sh \"<idea>\" [out-dir] [age]}"
OUT="${2:-./out/story}"
AGE="${3:-5}"
mkdir -p "$OUT"
cd "$OUT"

echo "== 1. Story (gpt-5.4-nano) =="
polli gen text --model openai/gpt-5.4-nano --max-tokens 600 --no-stream \
  "Write a short gentle bedtime story for a ${AGE}-year-old, about ${IDEA}. Three short scenes. For each scene give: a title (3 words max), the story text (40 words max), and one visual description for an illustrator (one sentence). End with one line: Goodnight, little light. Keep it warm, simple, in English." \
  --output story.md < /dev/null

echo "== 2. Illustrations (flux.1-schnell, \$0.002 each) =="
# NOTE: replace <HERO> with the hero sentence from story.md, verbatim in all 3 prompts.
# The prompts below use the Luna example; edit them to match your story.
HERO="a tiny cute firefly with a warm glowing belly"
STYLE="soft watercolor children's book illustration, gentle, cozy, dreamy"
polli gen image "$STYLE, $HERO, hiding in a small glass jar, dark blue night garden" \
  --model black-forest-labs/flux.1-schnell --width 512 --height 512 --seed 7 \
  --output scene1.jpg < /dev/null
polli gen image "$STYLE, $HERO, next to a big sleepy friendly owl under warm twinkling stars" \
  --model black-forest-labs/flux.1-schnell --width 512 --height 512 --seed 7 \
  --output scene2.jpg < /dev/null
polli gen image "$STYLE, $HERO, floating among smiling glowing flowers in a night garden" \
  --model black-forest-labs/flux.1-schnell --width 512 --height 512 --seed 7 \
  --output scene3.jpg < /dev/null

echo "== 3. Narration (openai/tts-1) =="
echo "Write the story text (no titles, no illustrator notes, ~130 words max) into narration.txt, then:"
echo "  polli gen audio --model openai/tts-1 --output narration.mp3 < narration.txt"
echo ""
echo "Done (steps 1-2). Story: $OUT/story.md — illustrations: scene1-3.jpg"
echo "Then assemble index.html (see SKILL.md step 6) and check everything (step 7)."
