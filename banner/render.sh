#!/usr/bin/env bash
# Renders banner/banner.html to github-banner.png (3200x1000, 2x scale) using headless Google Chrome.
# Usage: ./banner/render.sh   (run from anywhere; needs Google Chrome and an internet connection for Google Fonts)
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
OUT="$DIR/../github-banner.png"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"

"$CHROME" --headless=new --disable-gpu --hide-scrollbars \
  --force-device-scale-factor=2 --default-background-color=00000000 \
  --window-size=1600,500 --virtual-time-budget=8000 \
  --screenshot="$OUT" "file://$DIR/banner.html" >/dev/null 2>&1

echo "Banner written to $(cd "$(dirname "$OUT")" && pwd)/github-banner.png"
