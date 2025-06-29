From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 25.05] [python3Packages.]ruff: 0.11.10 -> 0.11.13
Date: Sun, 29 Jun 2025 22:10:07 +0000
Message-ID: <421101.c3017184725@nixpkgs.nixlore.dev>
In-Reply-To: <421101@nixpkgs.nixlore.dev>
References: <421101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421101#issuecomment-3017184725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421101`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/15959686717

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 95 packages built:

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
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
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
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vectorcode
- vectorcode.dist
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist

---
### `aarch64-linux` (sandbox = true)

  :x: 25 packages failed to build:

- litellm
- litellm.dist
- oterm
- oterm.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vunnel
- vunnel.dist

  :white_check_mark: 62 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- maigret
- maigret.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python312Packages.ifcopenshell
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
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
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.ifcopenshell
- python313Packages.marimo
- python313Packages.marimo.dist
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
- python313Packages.xsdata
- python313Packages.xsdata.dist
- ruff
- vscode-extensions.charliermarsh.ruff

---

Error logs: `aarch64-linux`

python312Packages.mcp
<pre>tests/server/fastmcp/prompts/test_base.py ...........                    [ 13%]
tests/server/fastmcp/prompts/test_manager.py ........                    [ 18%]
tests/server/fastmcp/resources/test_file_resources.py .......            [ 22%]
tests/server/fastmcp/resources/test_function_resources.py ........       [ 26%]
tests/server/fastmcp/resources/test_resource_manager.py ........         [ 30%]
tests/server/fastmcp/resources/test_resource_template.py ........        [ 34%]
tests/server/fastmcp/resources/test_resources.py .....                   [ 37%]
tests/server/fastmcp/servers/test_file_server.py .....                   [ 40%]
tests/server/fastmcp/test_func_metadata.py .......                       [ 44%]
tests/server/fastmcp/test_parameter_descriptions.py .                    [ 44%]
tests/server/fastmcp/test_server.py .................................... [ 63%]
.......                                                                  [ 67%]
tests/server/fastmcp/test_tool_manager.py ......................         [ 79%]
tests/server/test_lifespan.py ..                                         [ 80%]
tests/server/test_read_resource.py ...                                   [ 82%]
tests/server/test_session.py ..                                          [ 83%]
tests/server/test_stdio.py .                                             [ 83%]
tests/shared/test_memory.py .                                            [ 84%]
tests/shared/test_session.py ..                                          [ 85%]
tests/shared/test_sse.py ..</pre>

python313Packages.gradio
<pre>Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kc1kv41ry95i4jnysaj0gkflh4qw1ij6-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tsconfig.json"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
Configuring pnpm store</pre>

python313Packages.xhtml2pdf
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/nq3q891qbigf1krvi92n134829fa6sp6-python3.13-xhtml2pdf-0.2.17-dist
checking for references to /build/ in /nix/store/nq3q891qbigf1krvi92n134829fa6sp6-python3.13-xhtml2pdf-0.2.17-dist...
patching script interpreter paths in /nix/store/nq3q891qbigf1krvi92n134829fa6sp6-python3.13-xhtml2pdf-0.2.17-dist
Rewriting #!/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3/bin/python3.13 to #!/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3
wrapping `/nix/store/i5xjg9iahvp4zf620mwni5vqjhmbfb7f-python3.13-xhtml2pdf-0.2.17/bin/pisa'...
Rewriting #!/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3/bin/python3.13 to #!/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3
wrapping `/nix/store/i5xjg9iahvp4zf620mwni5vqjhmbfb7f-python3.13-xhtml2pdf-0.2.17/bin/xhtml2pdf'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: xhtml2pdf xhtml2pdf.pisa</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- litellm
- litellm.dist
- oterm
- oterm.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- vectorcode
- vectorcode.dist
- vunnel
- vunnel.dist

  :white_check_mark: 58 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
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
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.marimo
- python313Packages.marimo.dist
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
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- ruff
- vscode-extensions.charliermarsh.ruff

---

Error logs: `x86_64-darwin`

python312Packages.mcp
<pre>            except ConnectionRefusedError:
                time.sleep(0.1)
                attempt += 1
        else:
>           raise RuntimeError(f"Server failed to start after {max_attempts} attempts")
E           RuntimeError: Server failed to start after 20 attempts

tests/shared/test_ws.py:137: RuntimeError
---------------------------- Captured stdout setup -----------------------------
starting process
waiting for server to start
=========================== short test summary info ============================
ERROR tests/shared/test_sse.py::test_raw_sse_connection - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_sse.py::test_sse_client_happy_request_and_response - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_sse.py::test_sse_client_exception_handling - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_basic_connection - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_happy_request_and_response - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_exception_handling - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_timeout - RuntimeError: Server failed to start after 20 attempts
=========== 178 passed, 1 skipped, 2 deselected, 7 errors in 58.50s ============</pre>

python313Packages.gradio
<pre><--- JS stacktrace --->

FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----

 1: 0x10acc92a5 node::OOMErrorHandler(char const*, v8::OOMDetails const&) [/nix/store/086zjv14ipka2vbpgwil3xyvi5ml4vh3-nodejs-22.14.0/bin/node]
 2: 0x10aef7bab v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/nix/store/086zjv14ipka2vbpgwil3xyvi5ml4vh3-nodejs-22.14.0/bin/node]
 3: 0x10b149147 v8::internal::Heap::FatalProcessOutOfMemory(char const*) [/nix/store/086zjv14ipka2vbpgwil3xyvi5ml4vh3-nodejs-22.14.0/bin/node]
 4: 0x10b14707c v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) [/nix/store/086zjv14ipka2vbpgwil3xyvi5ml4vh3-nodejs-22.14.0/bin/node]
 5: 0x10b1392d5 v8::internal::HeapAllocator::AllocateRawWithLightRetrySlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/086zjv14ipka2vbpgwil3xyvi5ml4vh3-nodejs-22.14.0/bin/node]
 6: 0x10b139a95 v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/086zjv14ipka2vbpgwil3xyvi5ml4vh3-nodejs-22.14.0/bin/node]
 7: 0x10b11a393 v8::internal::Factory::NewFillerObject(int, v8::internal::AllocationAlignment, v8::internal::AllocationType, v8::internal::AllocationOrigin) [/nix/store/086zjv14ipka2vbpgwil3xyvi5ml4vh3-nodejs-22.14.0/bin/node]
 8: 0x10b5f0039 v8::internal::Runtime_AllocateInYoungGeneration(int, unsigned long*, v8::internal::Isolate*) [/nix/store/086zjv14ipka2vbpgwil3xyvi5ml4vh3-nodejs-22.14.0/bin/node]
 9: 0x10bac6bf6 Builtins_CEntry_Return1_ArgvOnStack_NoBuiltinExit [/nix/store/086zjv14ipka2vbpgwil3xyvi5ml4vh3-nodejs-22.14.0/bin/node]
10: 0x113c1e7ff
11: 0x113fc7b94
/private/tmp/nix-build-python3.13-gradio-5.29.0.drv-0/source/js/app:
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  @self/app@1.49.7 build: `vite build && node after_build.js --emptyOutDir`
Exit status 134
 ELIFECYCLE  Command failed with exit code 134.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 22 packages failed to build:

- litellm
- litellm.dist
- oterm
- oterm.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- vectorcode
- vectorcode.dist

  :white_check_mark: 56 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- openapi-python-client
- openapi-python-client.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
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
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.marimo
- python313Packages.marimo.dist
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
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- ruff
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist

---

Error logs: `aarch64-darwin`

python312Packages.mcp
<pre>        print("starting process")
        proc.start()

        # Wait for server to be running
        max_attempts = 20
        attempt = 0
        print("waiting for server to start")
        while attempt < max_attempts:
            try:
                with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
>                   s.connect(("127.0.0.1", server_port))
E                   PermissionError: [Errno 1] Operation not permitted

tests/shared/test_ws.py:131: PermissionError
---------------------------- Captured stdout setup -----------------------------
starting process
waiting for server to start
=========================== short test summary info ============================
ERROR tests/shared/test_ws.py::test_ws_client_basic_connection - PermissionError: [Errno 1] Operation not permitted
============ 184 passed, 1 skipped, 2 deselected, 1 error in 23.12s ============</pre>

python313Packages.mcp
<pre>        proc.start()

        # Wait for server to be running
        max_attempts = 20
        attempt = 0
        print("waiting for server to start")
        while attempt < max_attempts:
            try:
                with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
>                   s.connect(("127.0.0.1", server_port))
E                   PermissionError: [Errno 1] Operation not permitted

tests/shared/test_ws.py:131: PermissionError
---------------------------- Captured stdout setup -----------------------------
starting process
waiting for server to start
=========================== short test summary info ============================
ERROR tests/shared/test_sse.py::test_raw_sse_connection - PermissionError: [Errno 1] Operation not permitted
ERROR tests/shared/test_ws.py::test_ws_client_happy_request_and_response - PermissionError: [Errno 1] Operation not permitted
============ 183 passed, 1 skipped, 2 deselected, 2 errors in 9.07s ============</pre>
