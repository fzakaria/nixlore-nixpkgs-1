From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 22:40:50 +0000
Message-ID: <350654.c2433655191@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2433655191
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 350654` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- nbqa
- nbqa.dist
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

  34 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- openapi-python-client
- openapi-python-client.dist
- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python311Packages.marimo
- python311Packages.marimo.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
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
