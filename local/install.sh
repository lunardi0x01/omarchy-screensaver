#!/bin/bash
# Build this branch (tokyo-night: upstream main + omacom/omarchy-screensaver#7
# font fallback + --effect-args) and install it as ~/.local/bin/my-screensaver.
# Run after pulling or after rebasing on upstream.
set -euo pipefail
cd "$(dirname "$0")/.."
mise exec rust@1.100.1 -- cargo build --release
install -Dm755 target/release/omarchy-launch-screensaver "$HOME/.local/bin/my-screensaver"
echo "Installed $HOME/.local/bin/my-screensaver ($(git rev-parse --short HEAD))"
