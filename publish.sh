#!/bin/sh
# Publishes Toolwright (was Kenzie's Kit, then The Pegboard) to GitHub Pages.
# Source of truth: ../scrollcraft/builds/stillwater (edit picks.js there).
# This folder is the public repo kenziemcgonnell390-arch/kenzies-kit; only the
# files the page needs are copied in, so notes and other builds stay private.
set -e
cd "$(dirname "$0")"
SRC=../scrollcraft/builds/stillwater
for f in index.html page.js picks.js ground.js scrollcraft.js scrollcraft.css site.css og-image.jpg; do
  cp "$SRC/$f" "docs/$f"
done
touch docs/.nojekyll
git add -A docs publish.sh
if git diff --cached --quiet; then echo "Nothing changed."; exit 0; fi
git commit -q -m "Rename The Pegboard to Toolwright" -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"
git push -q
echo "Pushed. Live in a minute at https://kenziemcgonnell390-arch.github.io/kenzies-kit/"
