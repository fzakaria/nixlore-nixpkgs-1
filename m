From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Thu, 05 Jun 2025 09:26:46 +0000
Message-ID: <412528.c2943432024@nixpkgs.nixlore.dev>
In-Reply-To: <412528@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#issuecomment-2943432024
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412528`
Commit: `63c6d5b4426d71972b1b0fb49781f1bb67f825b0`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 38 packages built:

- nixpkgs-manual
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.chromadb_0
- python312Packages.chromadb_0.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.chromadb_0
- python313Packages.chromadb_0.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- python312Packages.chromadb_0
- python312Packages.chromadb_0.dist
- python313Packages.chromadb_0
- python313Packages.chromadb_0.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 29 packages built:

- nixpkgs-manual
- private-gpt
- private-gpt.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- seagoat
- seagoat.dist

---
### `x86_64-darwin`

  :white_check_mark: 30 packages built:

- nixpkgs-manual
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.chromadb_0
- python312Packages.chromadb_0.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.chromadb_0
- python313Packages.chromadb_0.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-darwin`

  :white_check_mark: 30 packages built:

- nixpkgs-manual
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.chromadb_0
- python312Packages.chromadb_0.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.chromadb_0
- python313Packages.chromadb_0.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-linux`

python312Packages.chromadb_0
<pre>checking for references to /build/ in /nix/store/l94g4z5ppa15bjl1210fj56fz8p2f5vp-python3.12-chromadb_0-0.6.3-dist...
patching script interpreter paths in /nix/store/l94g4z5ppa15bjl1210fj56fz8p2f5vp-python3.12-chromadb_0-0.6.3-dist
Rewriting #!/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3.12 to #!/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10
wrapping `/nix/store/yalym1309qj1nhksicny4qbvbgq4c7vv-python3.12-chromadb_0-0.6.3/bin/chroma'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: chromadb
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.

/nix/store/yl6lbb0snkqfd8bf60rb5lyar7zsg5d1-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   861 Aborted                 (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3.12 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )</pre>

python313Packages.chromadb_0
<pre>checking for references to /build/ in /nix/store/sr1v5nzi26b1nnaac2ixs19p7yfbx9f5-python3.13-chromadb_0-0.6.3-dist...
patching script interpreter paths in /nix/store/sr1v5nzi26b1nnaac2ixs19p7yfbx9f5-python3.13-chromadb_0-0.6.3-dist
Rewriting #!/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3/bin/python3.13 to #!/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3
wrapping `/nix/store/ydcyqik1jilkzx31l2rx18yp2a737r2m-python3.13-chromadb_0-0.6.3/bin/chroma'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: chromadb
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.

/nix/store/6gzrrn84rmfwx71azcwl098sn2zsj11s-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   861 Aborted                 (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )</pre>
