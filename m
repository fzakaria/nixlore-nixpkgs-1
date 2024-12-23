From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: Build as a standalone without Python
Date: Mon, 23 Dec 2024 17:07:36 +0000
Message-ID: <358029.c2560041975@nixpkgs.nixlore.dev>
In-Reply-To: <358029@nixpkgs.nixlore.dev>
References: <358029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358029#issuecomment-2560041975
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358029`

---
### `x86_64-linux`

  :x: 17 packages failed to build:

- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 40 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- maigret
- maigret.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python312Packages.ifcopenshell
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.ruff
- python312Packages.ruff.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
- tests.devShellTools.nixos
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vunnel
- vunnel.dist

---
### `aarch64-linux`

  :x: 17 packages failed to build:

- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 40 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- maigret
- maigret.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python312Packages.ifcopenshell
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.ruff
- python312Packages.ruff.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
- tests.devShellTools.nixos
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vunnel
- vunnel.dist

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- python312Packages.ifcopenshell

  :x: 31 packages failed to build:

- maigret
- maigret.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  :white_check_mark: 25 packages built:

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
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.ruff
- python312Packages.ruff.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
- vunnel
- vunnel.dist

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- python312Packages.ifcopenshell

  :x: 31 packages failed to build:

- maigret
- maigret.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  :white_check_mark: 25 packages built:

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
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.ruff
- python312Packages.ruff.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
- vunnel
- vunnel.dist
