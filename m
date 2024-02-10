From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.1.15 -> 0.2.1
Date: Sat, 10 Feb 2024 10:51:23 +0000
Message-ID: <287723.c1936971114@nixpkgs.nixlore.dev>
In-Reply-To: <287723@nixpkgs.nixlore.dev>
References: <287723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287723#issuecomment-1936971114
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 287723` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist

  10 packages failed to build:

- maigret
- maigret.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- sasview
- sasview.dist

  14 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- emacsPackages.lsp-bridge
- nbqa
- nbqa.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
