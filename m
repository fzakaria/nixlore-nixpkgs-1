From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.3.1 -> 0.3.2
Date: Sat, 09 Mar 2024 16:32:52 +0000
Message-ID: <294523.c1986907058@nixpkgs.nixlore.dev>
In-Reply-To: <294523@nixpkgs.nixlore.dev>
References: <294523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294523#issuecomment-1986907058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 294523` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  20 packages failed to build:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- maigret
- maigret.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- sasview
- sasview.dist

  11 packages built:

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
