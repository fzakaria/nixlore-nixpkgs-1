From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Fri, 06 Jun 2025 15:03:35 +0000
Message-ID: <412528.c2949545765@nixpkgs.nixlore.dev>
In-Reply-To: <412528@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#issuecomment-2949545765
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412528`
Commit: `0963f9e737eec03d9186f02063028d48264f4c9d`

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
<pre>  File "/nix/store/a3q88rdni6kr08d2kqb9sy3zwrhyjy2a-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 975 in genitems
  File "/nix/store/a3q88rdni6kr08d2kqb9sy3zwrhyjy2a-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 809 in perform_collect
  File "/nix/store/a3q88rdni6kr08d2kqb9sy3zwrhyjy2a-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 347 in pytest_collection
  File "/nix/store/vbkqq1wnfxyvj5508bfy0hyl2wsdzdjv-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/vbkqq1wnfxyvj5508bfy0hyl2wsdzdjv-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/vbkqq1wnfxyvj5508bfy0hyl2wsdzdjv-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/a3q88rdni6kr08d2kqb9sy3zwrhyjy2a-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 336 in _main
  File "/nix/store/a3q88rdni6kr08d2kqb9sy3zwrhyjy2a-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/a3q88rdni6kr08d2kqb9sy3zwrhyjy2a-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/vbkqq1wnfxyvj5508bfy0hyl2wsdzdjv-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/vbkqq1wnfxyvj5508bfy0hyl2wsdzdjv-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/vbkqq1wnfxyvj5508bfy0hyl2wsdzdjv-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/a3q88rdni6kr08d2kqb9sy3zwrhyjy2a-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/a3q88rdni6kr08d2kqb9sy3zwrhyjy2a-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/a3q88rdni6kr08d2kqb9sy3zwrhyjy2a-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/bb18p3kqczldy903jlyx8l67f8frmnhw-pytest-check-hook/nix-support/setup-hook: line 23:   884 Aborted                 (core dumped) /nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.chromadb_0
<pre>  File "/nix/store/lcxwcpg47mcmz96c7dd2qswagb6vz6kv-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 975 in genitems
  File "/nix/store/lcxwcpg47mcmz96c7dd2qswagb6vz6kv-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 809 in perform_collect
  File "/nix/store/lcxwcpg47mcmz96c7dd2qswagb6vz6kv-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 347 in pytest_collection
  File "/nix/store/yn8wwxzjya9askj7z6r0ifcl75m2f0ps-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/yn8wwxzjya9askj7z6r0ifcl75m2f0ps-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/yn8wwxzjya9askj7z6r0ifcl75m2f0ps-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/lcxwcpg47mcmz96c7dd2qswagb6vz6kv-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 336 in _main
  File "/nix/store/lcxwcpg47mcmz96c7dd2qswagb6vz6kv-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/lcxwcpg47mcmz96c7dd2qswagb6vz6kv-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/yn8wwxzjya9askj7z6r0ifcl75m2f0ps-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/yn8wwxzjya9askj7z6r0ifcl75m2f0ps-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/yn8wwxzjya9askj7z6r0ifcl75m2f0ps-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/lcxwcpg47mcmz96c7dd2qswagb6vz6kv-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/lcxwcpg47mcmz96c7dd2qswagb6vz6kv-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/lcxwcpg47mcmz96c7dd2qswagb6vz6kv-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/yc24s618rxryxs5w96z9iym4zqlwj6qf-pytest-check-hook/nix-support/setup-hook: line 23:   884 Aborted                 (core dumped) /nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3/bin/python3.13 "${flagsArray[@]}"</pre>
