From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlite-vec: init at 0.1.6
Date: Thu, 10 Jul 2025 07:36:25 +0000
Message-ID: <420393.c3056083157@nixpkgs.nixlore.dev>
In-Reply-To: <420393@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393#issuecomment-3056083157
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420393`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16188939030

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.sqlite-vec
- python312Packages.sqlite-vec.dist
- python313Packages.sqlite-vec
- python313Packages.sqlite-vec.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.sqlite-vec
- python312Packages.sqlite-vec.dist
- python313Packages.sqlite-vec
- python313Packages.sqlite-vec.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.sqlite-vec
- python312Packages.sqlite-vec.dist
- python313Packages.sqlite-vec
- python313Packages.sqlite-vec.dist

---

Error logs: `x86_64-darwin`

python312Packages.sqlite-vec
<pre>  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/597aci5k85simnpr10aijb5lm14gx8hs-pytest-check-hook/nix-support/setup-hook: line 23:  5317 Illegal instruction: 4  /nix/store/q2y1zwszjmsap7r6nbk4dxbcsm47abfx-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.sqlite-vec
<pre>  File "/nix/store/dmbvjyd3z5yjba6xxljs2vlqa7xh8gkk-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/dmbvjyd3z5yjba6xxljs2vlqa7xh8gkk-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/620qb9c25m6dxfksypkpvbj43mj9wkm8-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/dmbvjyd3z5yjba6xxljs2vlqa7xh8gkk-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/dmbvjyd3z5yjba6xxljs2vlqa7xh8gkk-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/dmbvjyd3z5yjba6xxljs2vlqa7xh8gkk-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/620qb9c25m6dxfksypkpvbj43mj9wkm8-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/620qb9c25m6dxfksypkpvbj43mj9wkm8-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/620qb9c25m6dxfksypkpvbj43mj9wkm8-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/dmbvjyd3z5yjba6xxljs2vlqa7xh8gkk-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/dmbvjyd3z5yjba6xxljs2vlqa7xh8gkk-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/dmbvjyd3z5yjba6xxljs2vlqa7xh8gkk-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/620qb9c25m6dxfksypkpvbj43mj9wkm8-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/620qb9c25m6dxfksypkpvbj43mj9wkm8-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/620qb9c25m6dxfksypkpvbj43mj9wkm8-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/qc9f3akx56gw73hkb6gsx296966iibnm-pytest-check-hook/nix-support/setup-hook: line 23:  5319 Illegal instruction: 4  /nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/bin/python3.13 "${flagsArray[@]}"</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.sqlite-vec
- python312Packages.sqlite-vec.dist
- python313Packages.sqlite-vec
- python313Packages.sqlite-vec.dist
