From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.12.2 -> 0.12.3
Date: Fri, 11 Jul 2025 15:38:28 +0000
Message-ID: <424324.c3062781408@nixpkgs.nixlore.dev>
In-Reply-To: <424324@nixpkgs.nixlore.dev>
References: <424324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424324#issuecomment-3062781408
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424324`
Commit: `5ac40710867e5e8908ca1b911b1c728567e163dd`

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- oterm
- oterm.dist
- private-gpt
- private-gpt.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 100 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- mcp-proxy
- mcp-proxy.dist
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.ifcopenshell
- python312Packages.marimo
- python312Packages.marimo.dist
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
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.ifcopenshell
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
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
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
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
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist

---

Error logs: `x86_64-linux`

python312Packages.fastmcp
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_unauthorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_authorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_invalid_token_raises_401 - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_expired_token - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_bad_signature - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_insufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_sufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_unauthorized - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_ping - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_tools - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_call_tool - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_resources - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_read_resource - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_oauth_server_metadata_discovery - RuntimeError: Server failed to start after 10 attempts
=== 556 passed, 740 skipped, 1 deselected, 879 warnings, 14 errors in 42.30s ===</pre>

python313Packages.fastmcp
<pre>    def _get_wrapped_inner_schema(
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/server/test_proxy.py::TestPrompts::test_proxy_can_list_overwritten_prompt_if_disabled
  /nix/store/gj18w8bj2qjmiwl5ms2ffg213i6aj22q-python3.13-pydantic-2.11.4/lib/python3.13/site-packages/pydantic/json_schema.py:2233: RuntimeWarning: coroutine 'proxy_server' was never awaited
    for core_key, json_schema_key in mapping.items():
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/server/test_server.py::TestTools::test_mcp_tool_custom_name
  /nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/compat.py:49: RuntimeWarning: coroutine 'proxy_server' was never awaited
    def __getattr__(self, key: str) -> pluggy.HookCaller:
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/client/test_openapi.py::TestClientHeaders::test_client_headers_proxy - RuntimeError: Server failed to start after 10 attempts
==== 556 passed, 753 skipped, 1 deselected, 877 warnings, 1 error in 43.35s ====</pre>
