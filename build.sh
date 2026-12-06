#!/bin/sh
# Builds index.html (the GitHub Pages site) from page.html (the page body, also used for the Claude artifact).
cd "$(dirname "$0")"
URL="https://aditya-stha.github.io/portfolio/"
{
  printf '<!doctype html>\n<html lang="en">\n<head>\n'
  printf '<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
  printf '<meta name="description" content="Portfolio for an on-campus photo, graphics and video editor role: showreel, campaign graphics, packaging and the Nutravey brand case study.">\n'
  printf '<meta property="og:title" content="Photo. Graphics. Video. Portfolio">\n'
  printf '<meta property="og:description" content="Showreel, campaign graphics, packaging and a brand built from zero.">\n'
  printf '<meta property="og:image" content="%sassets/reels/everyday-ritual.jpg">\n<meta property="og:url" content="%s">\n<meta name="twitter:card" content="summary_large_image">\n' "$URL" "$URL"
  cat page.html
  printf '\n</html>\n'
} > index.html
echo "built index.html"
