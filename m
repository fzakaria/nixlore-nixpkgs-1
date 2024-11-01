From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.7.1 -> 0.7.2
Date: Fri, 01 Nov 2024 23:53:19 +0000
Message-ID: <352988.c2452731442@nixpkgs.nixlore.dev>
In-Reply-To: <352988@nixpkgs.nixlore.dev>
References: <352988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352988#issuecomment-2452731442
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352988`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- open-webui
- open-webui.dist
- python311Packages.marimo
- python311Packages.marimo.dist
- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-ssb-debugger
- python311Packages.skytemple-ssb-debugger.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- skytemple
- skytemple.dist
- vunnel
- vunnel.dist

  :white_check_mark: 46 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python311Packages.ifcopenshell
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.pytest-ruff
- python311Packages.pytest-ruff.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.ruff
- python311Packages.ruff.bin
- python311Packages.ruff.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.ifcopenshell
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- ruff (python312Packages.ruff)
- ruff.bin (python312Packages.ruff.bin)
- ruff.dist (python312Packages.ruff.dist)
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff-lsp
- ruff-lsp.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- open-webui
- open-webui.dist

  :x: 26 packages failed to build:

- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- python311Packages.ifcopenshell
- python311Packages.marimo
- python311Packages.marimo.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.skytemple-ssb-debugger
- python311Packages.skytemple-ssb-debugger.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.ifcopenshell
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- skytemple
- skytemple.dist
- vunnel
- vunnel.dist

  :white_check_mark: 36 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.pytest-ruff
- python311Packages.pytest-ruff.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.ruff
- python311Packages.ruff.bin
- python311Packages.ruff.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- ruff (python312Packages.ruff)
- ruff.bin (python312Packages.ruff.bin)
- ruff.dist (python312Packages.ruff.dist)
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff-lsp
- ruff-lsp.dist

---
### `x86_64-darwin`

  :fast_forward: 18 packages marked as broken and skipped:

- nbqa
- nbqa.dist
- open-webui
- open-webui.dist
- python311Packages.ifcopenshell
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.ifcopenshell
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist

  :x: 8 packages failed to build:

- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- python311Packages.marimo
- python311Packages.marimo.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- vunnel
- vunnel.dist

  :white_check_mark: 32 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python311Packages.pytest-ruff
- python311Packages.pytest-ruff.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.ruff
- python311Packages.ruff.bin
- python311Packages.ruff.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- ruff (python312Packages.ruff)
- ruff.bin (python312Packages.ruff.bin)
- ruff.dist (python312Packages.ruff.dist)
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff-lsp
- ruff-lsp.dist

---
### `aarch64-darwin`

  :fast_forward: 18 packages marked as broken and skipped:

- nbqa
- nbqa.dist
- open-webui
- open-webui.dist
- python311Packages.ifcopenshell
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.ifcopenshell
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist

  :x: 6 packages failed to build:

- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- python311Packages.marimo
- python311Packages.marimo.dist
- vunnel
- vunnel.dist

  :white_check_mark: 34 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.pytest-ruff
- python311Packages.pytest-ruff.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.ruff
- python311Packages.ruff.bin
- python311Packages.ruff.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- ruff (python312Packages.ruff)
- ruff.bin (python312Packages.ruff.bin)
- ruff.dist (python312Packages.ruff.dist)
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff-lsp
- ruff-lsp.dist
