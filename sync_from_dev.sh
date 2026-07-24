#!/usr/bin/env bash
# 開発リポ(my-company の edu-explainer-kit/dist)から配布リポへ Web ツールを再同期する。
# 使い方: ./sync_from_dev.sh  → git add/commit/push で GitHub Pages に反映。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
DIST="/Users/mikiokofune/my-company/.company/media/webツール/数学/edu-explainer-kit/dist/ロジスティック回帰"
cp "$DIST/"*.html "$ROOT/"
find "$ROOT" -maxdepth 1 -name ".DS_Store" -delete
echo "OK. 14 ページを同期した(内部設計ドキュメントは dist に無いため公開対象は HTML のみ)。差分:"
( cd "$ROOT" && git status --short )
