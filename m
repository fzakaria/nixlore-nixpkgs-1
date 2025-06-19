From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Thu, 19 Jun 2025 23:41:04 +0000
Message-ID: <417811.c2989396598@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2989396598
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417811`

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/15767710932

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux` (sandbox = true)

  :x: 3 packages failed to build:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-linux`

vectorcode
<pre>  File "/nix/store/ldnnbghlrg7zm8cgwx20nd3yvvm1c3vp-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 975 in genitems
  File "/nix/store/ldnnbghlrg7zm8cgwx20nd3yvvm1c3vp-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 809 in perform_collect
  File "/nix/store/ldnnbghlrg7zm8cgwx20nd3yvvm1c3vp-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 347 in pytest_collection
  File "/nix/store/wgcd872b1163l1l1r16f58wkmjhzw76s-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/wgcd872b1163l1l1r16f58wkmjhzw76s-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/wgcd872b1163l1l1r16f58wkmjhzw76s-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ldnnbghlrg7zm8cgwx20nd3yvvm1c3vp-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 336 in _main
  File "/nix/store/ldnnbghlrg7zm8cgwx20nd3yvvm1c3vp-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/ldnnbghlrg7zm8cgwx20nd3yvvm1c3vp-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/wgcd872b1163l1l1r16f58wkmjhzw76s-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/wgcd872b1163l1l1r16f58wkmjhzw76s-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/wgcd872b1163l1l1r16f58wkmjhzw76s-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ldnnbghlrg7zm8cgwx20nd3yvvm1c3vp-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/ldnnbghlrg7zm8cgwx20nd3yvvm1c3vp-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/ldnnbghlrg7zm8cgwx20nd3yvvm1c3vp-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/2r1kmw6cqp7y5irycz5sxha20qs0i32v-pytest-check-hook/nix-support/setup-hook: line 23:   492 Aborted                 (core dumped) /nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/bin/python3.13 "${flagsArray[@]}"</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
