#!/bin/bash
# Re-converts any new/changed TTML files and pushes to GitHub Pages.
set -e

TTML_DIR=~/Library/Group\ Containers/243LU875E5.groups.com.apple.podcasts/Library/Cache/Assets/TTML
SCRIPT=~/Downloads/ttml_to_html.py
OUT_DIR=~/Desktop/transcripts

echo "Converting transcripts..."
python3 "$SCRIPT" "$TTML_DIR" --out "$OUT_DIR"

echo "Pushing to GitHub..."
cd "$OUT_DIR"
git add *.html
git diff --cached --quiet && echo "Nothing new to push." && exit 0
git commit -m "Update transcripts $(date '+%Y-%m-%d')"
git push

echo "Done. Visit https://eishna.github.io/podcast-transcripts to annotate."
