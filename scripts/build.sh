#!/usr/bin/env bash
# Builds the release artifact: dist/<name>-<version>.tar.gz from the tracked files, reproducibly.
set -euo pipefail
version="${1:?usage: build.sh VERSION}"
[[ "$version" =~ ^[A-Za-z0-9._-]{1,64}$ ]] || { echo "bad version: $version" >&2; exit 2; }
name="$(basename "$(git rev-parse --show-toplevel)")"
mkdir -p dist
out="dist/$name-$version.tar.gz"
git archive --format=tar --prefix="$name-$version/" HEAD | gzip -n > "$out"
echo "$out"
