#!/bin/sh
# ビルドする commit の hash と日時を、文字列定数 `snip_version` として version.fix に書く。
# 追跡しているファイルに未 commit の変更があれば、hash の後に `-dirty` を付ける。
# snip のビルドの前に、fixproj.toml の preliminary_commands から走る。
set -eu
cd "$(dirname "$0")"
if hash=$(git rev-parse --short HEAD 2>/dev/null); then
    date=$(git log -1 --format=%cd --date=format:'%Y-%m-%d %H:%M')
    git diff --quiet HEAD || hash="$hash-dirty"
    version="$hash ($date)"
else
    version="unknown"
fi
{
    printf '// version.sh が作るファイル。手で編集しない。\n'
    printf 'module Snip.Version;\n\n'
    printf '// `snip --version` が表示する、ビルドした commit の hash と日時。\n'
    printf 'snip_version : String;\n'
    printf 'snip_version = "%s";\n' "$version"
} > version.fix.tmp
mv version.fix.tmp version.fix
