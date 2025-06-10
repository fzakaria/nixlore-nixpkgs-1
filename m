From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-language-pack: 0.7.3 -> 0.8.0
Date: Tue, 10 Jun 2025 01:26:06 +0000
Message-ID: <415199.c2957433278@nixpkgs.nixlore.dev>
In-Reply-To: <415199@nixpkgs.nixlore.dev>
References: <415199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415199#issuecomment-2957433278
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415199`
Commit: `3136a57347a9ec4648013d72ffa06f2bd1078685`

---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- aider-chat (python312Packages.aider-chat)
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist (python312Packages.aider-chat.dist)
- python312Packages.grep-ast
- python312Packages.grep-ast.dist
- python312Packages.tree-sitter-language-pack
- python312Packages.tree-sitter-language-pack.dist
- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 20 packages built:

- aider-chat (python312Packages.aider-chat)
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist (python312Packages.aider-chat.dist)
- python312Packages.grep-ast
- python312Packages.grep-ast.dist
- python312Packages.tree-sitter-language-pack
- python312Packages.tree-sitter-language-pack.dist
- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist

---
### `aarch64-darwin`

  :white_check_mark: 23 packages built:

- aider-chat (python312Packages.aider-chat)
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist (python312Packages.aider-chat.dist)
- python312Packages.grep-ast
- python312Packages.grep-ast.dist
- python312Packages.tree-sitter-language-pack
- python312Packages.tree-sitter-language-pack.dist
- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist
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
/nix/store/bb18p3kqczldy903jlyx8l67f8frmnhw-pytest-check-hook/nix-support/setup-hook: line 23:  1398 Aborted                 (core dumped) /nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3.12 "${flagsArray[@]}"</pre>

---

**Updated**: [vectorcode has been failing to build on aarch64-linux for a while.](https://hydra.nixos.org/job/nixpkgs/trunk/vectorcode.aarch64-linux/all)
