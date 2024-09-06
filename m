From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.6.3 -> 0.6.4
Date: Fri, 06 Sep 2024 00:07:14 +0000
Message-ID: <339848.c2332925891@nixpkgs.nixlore.dev>
In-Reply-To: <339848@nixpkgs.nixlore.dev>
References: <339848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339848#issuecomment-2332925891
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 339848` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- khoj
- khoj.dist
- nbqa
- nbqa.dist

  21 packages failed to build:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- python311Packages.langgraph
- python311Packages.langgraph-checkpoint-postgres
- python311Packages.langgraph-checkpoint-postgres.dist
- python311Packages.langgraph.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  85 packages built:

- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python311Packages.instructor
- python311Packages.instructor.dist
- python311Packages.langchain
- python311Packages.langchain-aws
- python311Packages.langchain-aws.dist
- python311Packages.langchain-azure-dynamic-sessions
- python311Packages.langchain-azure-dynamic-sessions.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.langchain-mongodb
- python311Packages.langchain-mongodb.dist
- python311Packages.langchain-openai
- python311Packages.langchain-openai.dist
- python311Packages.langchain-standard-tests
- python311Packages.langchain-standard-tests.dist
- python311Packages.langchain-text-splitters
- python311Packages.langchain-text-splitters.dist
- python311Packages.langchain.dist
- python311Packages.langgraph-checkpoint
- python311Packages.langgraph-checkpoint-sqlite
- python311Packages.langgraph-checkpoint-sqlite.dist
- python311Packages.langgraph-checkpoint.dist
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
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-standard-tests
- python312Packages.langchain-standard-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
- shell-gpt
- shell-gpt.dist
- vunnel
- vunnel.dist
