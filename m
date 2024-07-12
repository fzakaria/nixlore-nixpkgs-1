From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.5.0 -> 0.5.1
Date: Fri, 12 Jul 2024 07:21:23 +0000
Message-ID: <324823.c2224980636@nixpkgs.nixlore.dev>
In-Reply-To: <324823@nixpkgs.nixlore.dev>
References: <324823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324823#issuecomment-2224980636
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 324823` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- khoj
- khoj.dist
- open-webui
- open-webui.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist

  29 packages failed to build:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- emacsPackages.lsp-bridge
- nbqa
- nbqa.dist
- pentestgpt
- pentestgpt.dist
- python311Packages.langchain
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.langchain
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vunnel
- vunnel.dist

  31 packages built:

- python311Packages.instructor
- python311Packages.instructor.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langchain-text-splitters
- python311Packages.langchain-text-splitters.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
- shell-gpt
- shell-gpt.dist
