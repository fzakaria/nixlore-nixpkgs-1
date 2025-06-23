From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorcode: fixes
Date: Mon, 23 Jun 2025 20:51:07 +0000
Message-ID: <419344.c2997907010@nixpkgs.nixlore.dev>
In-Reply-To: <419344@nixpkgs.nixlore.dev>
References: <419344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419344#issuecomment-2997907010
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419344`
Commit: `c841e4ba74581a9a263a0bfb73b667435ea9b49e`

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
/nix/store/2r1kmw6cqp7y5irycz5sxha20qs0i32v-pytest-check-hook/nix-support/setup-hook: line 23:   709 Aborted                 (core dumped) /nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/bin/python3.13 "${flagsArray[@]}"</pre>
