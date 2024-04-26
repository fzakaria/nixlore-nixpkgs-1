From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.4.1 -> 0.4.2
Date: Fri, 26 Apr 2024 06:40:34 +0000
Message-ID: <306898.c2078727847@nixpkgs.nixlore.dev>
In-Reply-To: <306898@nixpkgs.nixlore.dev>
References: <306898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306898#issuecomment-2078727847
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 306898` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  24 packages failed to build:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- emacsPackages.lsp-bridge
- maigret
- maigret.dist
- nbqa
- nbqa.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- sasview
- sasview.dist
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vunnel
- vunnel.dist

  13 packages built:

- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
