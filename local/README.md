# My Screensaver (tokyo-night branch)

Personal build of Omarchy's native screensaver, installed as
`~/.local/bin/my-screensaver` by `local/install.sh`. My Idle and the system
menu's Screensaver entry run it as:

```
my-screensaver [force] --effect matrix --input <blank file> \
  --effect-args "--highlight-color 7dcfff --rain-color-gradient 7dcfff 7aa2f7 bb9af7 565f89 --rain-time 999999"
```

Branches:

- `main`: tracks `upstream/main` (omacom/omarchy-screensaver).
- `effect-args`: the `--effect-args` change, offered upstream as a PR.
- `tokyo-night`: what gets built. `main` + PR #7 (font fallback for katakana)
  + `effect-args`. When both are merged upstream, go back to Omarchy's own
  `omarchy-launch-screensaver` with the same arguments.
