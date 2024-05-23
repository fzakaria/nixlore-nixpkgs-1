From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.4.4 -> 0.4.5
Date: Thu, 23 May 2024 06:22:58 +0000
Message-ID: <313870.c2126322713@nixpkgs.nixlore.dev>
In-Reply-To: <313870@nixpkgs.nixlore.dev>
References: <313870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313870#issuecomment-2126322713
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 313870` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  31 packages marked as broken and skipped:

- emacsPackages.lsp-bridge
- khoj
- khoj.dist
- pentestgpt
- pentestgpt.dist
- python311Packages.instructor
- python311Packages.instructor.dist
- python311Packages.langchain
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langchain-text-splitters
- python311Packages.langchain-text-splitters.dist
- python311Packages.langchain.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.langchain
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- shell-gpt
- shell-gpt.dist

  16 packages failed to build:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- maigret
- maigret.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- sasview
- sasview.dist

  17 packages built:

- nbqa
- nbqa.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
- vunnel
- vunnel.dist
