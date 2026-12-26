#!/usr/bin/env bash
# Runs every check. Needs Node.js and the search engine (BLUE-BUTTON NEXT):
# its path is the first argument, otherwise the published file is downloaded.
set -e
cd "$(dirname "$0")/.."
engine="$1"
if [ -z "$engine" ]; then
  mkdir -p .cache
  engine=.cache/blue_button.js
  curl -sSf https://fikus-sup4ik.github.io/sinia_knopka.io/blue_button -o "$engine"
fi
node tools/build.js --check
node tests/check_es5.js odrazu.js
node tests/test_odrazu.js "$engine"
echo "ALL TESTS PASSED"
