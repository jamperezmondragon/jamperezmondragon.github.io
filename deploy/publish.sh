#!/usr/bin/env bash
# Publica un commit en jampm.org: deploy/publish.sh usuario@servidor [ref]
# Solo sube lo que está en git, sin deploy/ ni sudoku/tools/ (soluciones).
set -euo pipefail
host=${1:?usuario@servidor}; ref=${2:-HEAD}
cd "$(git rev-parse --show-toplevel)"
sha=$(git rev-parse --short=12 --verify "$ref^{commit}")
rel=$(date -u +%Y%m%d%H%M%S)-$sha
git archive "$sha" -- . ':(exclude)deploy' ':(exclude)sudoku/tools' ':(exclude).gitignore' |
  ssh "$host" "set -e; cd /srv/jampm; mkdir releases/$rel; chmod 755 releases/$rel
    tar -x -C releases/$rel; test -f releases/$rel/index.html
    ln -s releases/$rel .next; mv -T .next current"
echo "Publicado $rel"
