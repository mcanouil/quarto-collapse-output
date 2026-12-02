# Collapse Output Extension For Quarto

`collapse-output` is an extension for Quarto that folds code cell outputs into collapsible `<details>` elements in HTML documents.

Quarto folds source code with `code-fold`; this folds what the code produced.

## Installation

```bash
quarto add mcanouil/quarto-collapse-output@1.6.4
```

This will install the extension under the `_extensions` subdirectory.

If you are using version control, you will want to check in this directory.

## Turning the extension off

Set `enabled: false` under `extensions.collapse-output` in the front matter of a page.
The extension then leaves that page unchanged.

```yaml
extensions:
  collapse-output:
    enabled: false
```

## Documentation

The full documentation lives at <https://m.canouil.dev/quarto-collapse-output/>: every cell and document option, the two rendering methods, and folded output you can open.

[`example.qmd`](example.qmd) is a short, standalone starting point you can copy.

## Licence

[MIT](https://github.com/mcanouil/quarto-collapse-output?tab=MIT-1-ov-file#readme).
