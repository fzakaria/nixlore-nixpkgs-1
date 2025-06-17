From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.11.13 -> 0.12.0
Date: Tue, 17 Jun 2025 20:27:42 +0000
Message-ID: <417599.c2981740750@nixpkgs.nixlore.dev>
In-Reply-To: <417599@nixpkgs.nixlore.dev>
References: <417599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417599#issuecomment-2981740750
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417599`
Commit: `e67a823c8436157b3de44e6ca1d7fa7f558d4e70`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 109 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- maigret
- maigret.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- mcp-proxy
- mcp-proxy.dist
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- oterm
- oterm.dist
- private-gpt
- private-gpt.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.ifcopenshell
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.ruff
- python312Packages.ruff.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.ifcopenshell
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- rembg
- rembg.dist
- ruff
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 107 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- maigret
- maigret.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- mcp-proxy
- mcp-proxy.dist
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- oterm
- oterm.dist
- private-gpt
- private-gpt.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.ifcopenshell
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.ruff
- python312Packages.ruff.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.ifcopenshell
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- ruff
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist

---

Error logs: `x86_64-linux`

vectorcode
<pre> - Adding src/vectorcode/subcommands/drop.py -> vectorcode/subcommands/drop.py
 - Adding src/vectorcode/subcommands/hooks.py -> vectorcode/subcommands/hooks.py
 - Adding src/vectorcode/subcommands/init.py -> vectorcode/subcommands/init.py
 - Adding src/vectorcode/subcommands/ls.py -> vectorcode/subcommands/ls.py
 - Adding src/vectorcode/subcommands/prompt.py -> vectorcode/subcommands/prompt.py
 - Adding src/vectorcode/subcommands/query/__init__.py -> vectorcode/subcommands/query/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/__init__.py -> vectorcode/subcommands/query/reranker/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/base.py -> vectorcode/subcommands/query/reranker/base.py
 - Adding src/vectorcode/subcommands/query/reranker/cross_encoder.py -> vectorcode/subcommands/query/reranker/cross_encoder.py
 - Adding src/vectorcode/subcommands/query/reranker/naive.py -> vectorcode/subcommands/query/reranker/naive.py
 - Adding src/vectorcode/subcommands/update.py -> vectorcode/subcommands/update.py
 - Adding src/vectorcode/subcommands/vectorise.py -> vectorcode/subcommands/vectorise.py
 - Adding vectorcode-0.6.10.dist-info/RECORD -> vectorcode-0.6.10.dist-info/RECORD
Successfully built vectorcode-0.6.10-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for vectorcode-0.6.10-py3-none-any.whl
  - chromadb<=0.6.3 not satisfied by version 1.0.12</pre>

---

Error logs: `aarch64-linux`

vectorcode
<pre> - Adding src/vectorcode/subcommands/drop.py -> vectorcode/subcommands/drop.py
 - Adding src/vectorcode/subcommands/hooks.py -> vectorcode/subcommands/hooks.py
 - Adding src/vectorcode/subcommands/init.py -> vectorcode/subcommands/init.py
 - Adding src/vectorcode/subcommands/ls.py -> vectorcode/subcommands/ls.py
 - Adding src/vectorcode/subcommands/prompt.py -> vectorcode/subcommands/prompt.py
 - Adding src/vectorcode/subcommands/query/__init__.py -> vectorcode/subcommands/query/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/__init__.py -> vectorcode/subcommands/query/reranker/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/base.py -> vectorcode/subcommands/query/reranker/base.py
 - Adding src/vectorcode/subcommands/query/reranker/cross_encoder.py -> vectorcode/subcommands/query/reranker/cross_encoder.py
 - Adding src/vectorcode/subcommands/query/reranker/naive.py -> vectorcode/subcommands/query/reranker/naive.py
 - Adding src/vectorcode/subcommands/update.py -> vectorcode/subcommands/update.py
 - Adding src/vectorcode/subcommands/vectorise.py -> vectorcode/subcommands/vectorise.py
 - Adding vectorcode-0.6.10.dist-info/RECORD -> vectorcode-0.6.10.dist-info/RECORD
Successfully built vectorcode-0.6.10-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for vectorcode-0.6.10-py3-none-any.whl
  - chromadb<=0.6.3 not satisfied by version 1.0.12</pre>
