#!/usr/bin/env sh
set -e
mkdir -p build
rm -rf build/*
cp -r src/* build
for page in index.html cv.html; do
  pkgx npx --yes html-minifier@4.0.0 \
    --collapse-whitespace \
    --remove-comments \
    --minify-css true \
    --minify-js true \
    -o "build/$page" \
    "src/$page"
done
