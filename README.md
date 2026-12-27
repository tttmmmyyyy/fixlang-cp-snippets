# fixlang-cp-snippets

プログラミング言語 Fix で競技プログラミングをするときに、提出するソースへコピーして使うスニペット集です。

個人的なものですが、生成AIで作成あるいは改善されたコードを含むため、（[AtCoder生成AI対策ルール](https://info.atcoder.jp/entry/llm-rules-ja)）に従うために公開しているものです。

また、スニペットを貼り付けるツール `snip` もこのリポジトリに含まれます。
このツールを使って貼り付けると、AtCoder生成AIルールに従い、本リポジトリへのURLも書き込まれます。

### `snip` ツール

`tool` に、スニペットを貼るツール `snip` があります。以下のコマンドでビルド・インストールします。スニペットのソースはバイナリに埋め込まれます。

```sh
cd tool
fix build -O max -o snip
cp snip ~/.local/bin/
```

使い方：

```sh
snip pell                # main.fix に pell と、pell が使う integer、sqrt-mod を貼る
snip -f other.fix pell   # 貼り先のファイルを指定する
snip revert              # main.fix を最新のバックアップの中身に戻す
snip --list              # コード片の一覧
snip --version           # ビルドした commit の hash と日時
```

## スニペットの構成

`snip` が正しくスニペットを認識するようにするため、以下のようにスニペットを構成します。

- スニペットは、単位ごとに、`Snippets` 以下の 1 つのモジュール（ファイル）にします。`Snippets/Pell.fix` なら `module Snippets.Pell;` です。
- `snip` で指定する名前は、モジュールの名前を小文字にして、単語をハイフンでつないだものです。`Snippets.WarshallFloyd` なら `warshall-floyd` です。
- `import Snippets.X;` の行は、他のスニペット `X` に依存することを `snip` に伝えます。そのスニペットを貼るとき、`X` もまとめて貼られるようになります。

## テスト

```
fix test
```
