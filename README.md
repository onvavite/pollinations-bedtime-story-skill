# pollinations-bedtime-story-skill

[![Made with pollinations.ai](https://raw.githubusercontent.com/pollinations/pollinations/main/packages/ui/src/brand/badge-made-with.svg)](https://pollinations.ai/?ref=badge)

**Agent skill: turn one idea into an illustrated, narrated bedtime story
for a child — with Pollinations text, image and speech models.**

One idea in, one finished storybook out: a 3-scene story, one watercolor
picture per scene, a read-aloud narration, and a single HTML storybook page
with an audio player. Whole story: **$0.0149**, every call under $0.01.

## How it works

1. **Write** — `openai/gpt-5.4-nano` writes a 3-scene gentle story ($0.0002).
2. **Illustrate** — `black-forest-labs/flux.1-schnell` draws one picture per
   scene, same hero description every time ($0.002/scene).
3. **Narrate** — `openai/tts-1` reads the story aloud (~35 s, $0.0087).
4. **Assemble** — a storybook `index.html` with pictures, text and player.

Music is an optional, **paid-only** extra: `elevenmusic` refused the
free/quest balance with HTTP 402 (~$0.075 for 3 s, verified 27 Nov 2026).
The skill says the price first and only generates it on paid balance.

## Use it

Copy `SKILL.md` into your agent's skills folder, or run the script:

```bash
scripts/run.sh "Luna, a tiny firefly, is afraid of the dark" ./out/luna
```

Requires the [Pollinations CLI](https://www.npmjs.com/package/@pollinations/cli).

**Authentication — no API key needed:** run `polli auth login` and approve
the sign-in in your browser. It connects with your Pollinations account
(device flow via enter.pollinations.ai, billing through Pollinations Pay) —
you never have to supply your own API key. `POLLINATIONS_API_KEY` is only
an optional, advanced alternative for server-side / automated runs.

## Example

[`examples/luna/`](examples/luna/) — "Luna the Firefly", made end to end
with this skill on 27 Nov 2026: `story.md`, 3 illustrations, 35 s
narration (`narration.mp3`), storybook page (`index.html`) and 16:9
screenshot. Total spend: **$0.0149**.

![Luna the Firefly — storybook page](examples/luna/screenshot.png)

## Costs (verified 27 Nov 2026, `polli usage --history`)

| Step | Model | Measured cost |
|---|---|---|
| Story text | `openai/gpt-5.4-nano` | $0.0002 |
| 3 illustrations | `black-forest-labs/flux.1-schnell` | 3 × $0.0020 = $0.0060 |
| Narration (~130 words, 35 s) | `openai/tts-1` | $0.0087 |
| **Whole story** | | **$0.0149** |

## Format

Agent Skills format ([agentskills.io](https://agentskills.io)): `SKILL.md`
with `name` + `description` frontmatter, workflow, checks and costs.
