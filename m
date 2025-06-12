From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcode: 0.6.10 -> 0.6.12
Date: Thu, 12 Jun 2025 12:19:23 +0000
Message-ID: <416102.c2966478015@nixpkgs.nixlore.dev>
In-Reply-To: <416102@nixpkgs.nixlore.dev>
References: <416102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416102#issuecomment-2966478015
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416102`
Commit: `25ce721a63c71e090d9731d8f41422acbd768b33`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-linux`

vectorcode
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
/nix/store/bb18p3kqczldy903jlyx8l67f8frmnhw-pytest-check-hook/nix-support/setup-hook: line 23:   461 Aborted                 (core dumped) /nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3.12 "${flagsArray[@]}"</pre>
