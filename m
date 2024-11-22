From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.7.4 -> 0.8.0
Date: Fri, 22 Nov 2024 11:59:03 +0000
Message-ID: <358120.c2493592547@nixpkgs.nixlore.dev>
In-Reply-To: <358120@nixpkgs.nixlore.dev>
References: <358120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358120#issuecomment-2493592547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358120`

---
### `x86_64-linux`

  :white_check_mark: 46 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- open-webui
- open-webui.dist
- openapi-python-client
- openapi-python-client.dist
- python311Packages.ifcopenshell
- python311Packages.marimo
- python311Packages.marimo.dist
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
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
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
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff-lsp
- ruff-lsp.dist
- vunnel
- vunnel.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- open-webui
- open-webui.dist

  :white_check_mark: 44 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python311Packages.ifcopenshell
- python311Packages.marimo
- python311Packages.marimo.dist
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
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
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
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff-lsp
- ruff-lsp.dist
- vunnel
- vunnel.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- python311Packages.ifcopenshell
- python312Packages.ifcopenshell

  :x: 4 packages failed to build:

- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist

  :white_check_mark: 38 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python311Packages.marimo
- python311Packages.marimo.dist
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
- vunnel
- vunnel.dist

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python311Packages.ifcopenshell
- python312Packages.ifcopenshell

  :x: 6 packages failed to build:

- open-webui
- open-webui.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist

  :white_check_mark: 38 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python311Packages.marimo
- python311Packages.marimo.dist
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
- vunnel
- vunnel.dist
