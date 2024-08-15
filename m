From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.5.7 -> 0.6.0
Date: Thu, 15 Aug 2024 15:00:49 +0000
Message-ID: <334856.c2291474551@nixpkgs.nixlore.dev>
In-Reply-To: <334856@nixpkgs.nixlore.dev>
References: <334856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334856#issuecomment-2291474551
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 334856` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- khoj
- khoj.dist
- nbqa
- nbqa.dist

  51 packages failed to build:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python311Packages.langchain
- python311Packages.langchain-azure-dynamic-sessions
- python311Packages.langchain-azure-dynamic-sessions.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.langchain-mongodb
- python311Packages.langchain-mongodb.dist
- python311Packages.langchain-openai
- python311Packages.langchain-openai.dist
- python311Packages.langchain-text-splitters
- python311Packages.langchain-text-splitters.dist
- python311Packages.langchain.dist
- python311Packages.langgraph
- python311Packages.langgraph.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.langchain
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  35 packages built:

- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- python311Packages.instructor
- python311Packages.instructor.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist
- python311Packages.marimo
- python311Packages.marimo.dist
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
- vunnel
- vunnel.dist
