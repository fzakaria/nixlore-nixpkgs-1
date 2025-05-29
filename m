From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.weasyprint: cleanup, mark as broken on darwin
Date: Thu, 29 May 2025 22:09:22 +0000
Message-ID: <412183.c2920695968@nixpkgs.nixlore.dev>
In-Reply-To: <412183@nixpkgs.nixlore.dev>
References: <412183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412183#issuecomment-2920695968
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412183`
Commit: `24f8770e81f4b8fccf21e67bb22c4039df6b4cab`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 24 packages built:

- md2pdf (python312Packages.md2pdf)
- md2pdf.dist (python312Packages.md2pdf.dist)
- python312Packages.dnachisel
- python312Packages.dnachisel.dist
- python312Packages.flametree
- python312Packages.flametree.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- trytond (python312Packages.trytond)
- trytond.dist (python312Packages.trytond.dist)
- python312Packages.weasyprint
- python312Packages.weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python313Packages.trytond
- python313Packages.trytond.dist
- python313Packages.weasyprint
- python313Packages.weasyprint.dist

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 24 packages built:

- md2pdf (python312Packages.md2pdf)
- md2pdf.dist (python312Packages.md2pdf.dist)
- python312Packages.dnachisel
- python312Packages.dnachisel.dist
- python312Packages.flametree
- python312Packages.flametree.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- trytond (python312Packages.trytond)
- trytond.dist (python312Packages.trytond.dist)
- python312Packages.weasyprint
- python312Packages.weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python313Packages.trytond
- python313Packages.trytond.dist
- python313Packages.weasyprint
- python313Packages.weasyprint.dist

---
### `x86_64-darwin`

  :x: 20 packages failed to build:

- md2pdf (python312Packages.md2pdf)
- md2pdf.dist (python312Packages.md2pdf.dist)
- python312Packages.dnachisel
- python312Packages.dnachisel.dist
- python312Packages.flametree
- python312Packages.flametree.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python312Packages.weasyprint
- python312Packages.weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python313Packages.weasyprint
- python313Packages.weasyprint.dist

---
### `aarch64-darwin`

  :x: 20 packages failed to build:

- md2pdf (python312Packages.md2pdf)
- md2pdf.dist (python312Packages.md2pdf.dist)
- python312Packages.dnachisel
- python312Packages.dnachisel.dist
- python312Packages.flametree
- python312Packages.flametree.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python312Packages.weasyprint
- python312Packages.weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python313Packages.weasyprint
- python313Packages.weasyprint.dist

---

Error logs: `x86_64-darwin`

python312Packages.weasyprint
<pre>  File "/nix/store/v87l3dm998xrdgvxl8rlsz14afhcz531-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/v87l3dm998xrdgvxl8rlsz14afhcz531-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/3hs94cljx7xm6wdwmjpfd4gw75ppykxa-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/v87l3dm998xrdgvxl8rlsz14afhcz531-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/v87l3dm998xrdgvxl8rlsz14afhcz531-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/v87l3dm998xrdgvxl8rlsz14afhcz531-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/3hs94cljx7xm6wdwmjpfd4gw75ppykxa-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/3hs94cljx7xm6wdwmjpfd4gw75ppykxa-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/3hs94cljx7xm6wdwmjpfd4gw75ppykxa-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/v87l3dm998xrdgvxl8rlsz14afhcz531-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/v87l3dm998xrdgvxl8rlsz14afhcz531-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/v87l3dm998xrdgvxl8rlsz14afhcz531-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/3hs94cljx7xm6wdwmjpfd4gw75ppykxa-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/3hs94cljx7xm6wdwmjpfd4gw75ppykxa-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/3hs94cljx7xm6wdwmjpfd4gw75ppykxa-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: PIL._imaging, _cffi_backend, _brotli, PIL._imagingmath (total: 4)
/nix/store/c8dnp2218haafw7rpx22hd5sf797sd7b-pytest-check-hook/nix-support/setup-hook: line 23: 72327 Segmentation fault: 11  /nix/store/g13l84j8gn1fdhl3pzkg2r9ip9jz1hhd-python3-3.12.10/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.weasyprint
<pre>  File "/nix/store/r81da7va20bm5xhi9kbfpwx5zhy8n8yz-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r81da7va20bm5xhi9kbfpwx5zhy8n8yz-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/qkbfv4xiyp7xf5kl220bqry9dknglix4-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/r81da7va20bm5xhi9kbfpwx5zhy8n8yz-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/r81da7va20bm5xhi9kbfpwx5zhy8n8yz-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r81da7va20bm5xhi9kbfpwx5zhy8n8yz-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/qkbfv4xiyp7xf5kl220bqry9dknglix4-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/qkbfv4xiyp7xf5kl220bqry9dknglix4-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/qkbfv4xiyp7xf5kl220bqry9dknglix4-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/r81da7va20bm5xhi9kbfpwx5zhy8n8yz-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/r81da7va20bm5xhi9kbfpwx5zhy8n8yz-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r81da7va20bm5xhi9kbfpwx5zhy8n8yz-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/qkbfv4xiyp7xf5kl220bqry9dknglix4-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/qkbfv4xiyp7xf5kl220bqry9dknglix4-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/qkbfv4xiyp7xf5kl220bqry9dknglix4-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: PIL._imaging, _cffi_backend, _brotli, PIL._imagingmath (total: 4)
/nix/store/m22pd74av41dx1laafslxz8cjljffg8w-pytest-check-hook/nix-support/setup-hook: line 23: 74562 Segmentation fault: 11  /nix/store/gbrigjhghz9v2p0zf9b2fnvs0g0yx7q4-python3-3.13.3/bin/python3.13 "${flagsArray[@]}"</pre>

---

Error logs: `aarch64-darwin`

python312Packages.weasyprint
<pre>  File "/nix/store/vxv0rpgy2d9z50d30zpznrch3ldj2r30-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/vxv0rpgy2d9z50d30zpznrch3ldj2r30-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/93znhry0ccspy50j4wq3jz93f73n2536-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/vxv0rpgy2d9z50d30zpznrch3ldj2r30-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/vxv0rpgy2d9z50d30zpznrch3ldj2r30-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/vxv0rpgy2d9z50d30zpznrch3ldj2r30-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/93znhry0ccspy50j4wq3jz93f73n2536-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/93znhry0ccspy50j4wq3jz93f73n2536-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/93znhry0ccspy50j4wq3jz93f73n2536-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/vxv0rpgy2d9z50d30zpznrch3ldj2r30-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/vxv0rpgy2d9z50d30zpznrch3ldj2r30-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/vxv0rpgy2d9z50d30zpznrch3ldj2r30-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/93znhry0ccspy50j4wq3jz93f73n2536-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/93znhry0ccspy50j4wq3jz93f73n2536-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/93znhry0ccspy50j4wq3jz93f73n2536-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: PIL._imaging, _cffi_backend, _brotli, PIL._imagingmath (total: 4)
/nix/store/zp73h3jp7jq1xhkdxdikmlsb17lzbkg8-pytest-check-hook/nix-support/setup-hook: line 23: 72230 Segmentation fault: 11  /nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.weasyprint
<pre>  File "/nix/store/wi0ngrw2ikfyhbr01idkigf9y2xxzvbf-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/wi0ngrw2ikfyhbr01idkigf9y2xxzvbf-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/dilxc8d21dlqvzh3lgia4m7xppkr23sh-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/wi0ngrw2ikfyhbr01idkigf9y2xxzvbf-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/wi0ngrw2ikfyhbr01idkigf9y2xxzvbf-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/wi0ngrw2ikfyhbr01idkigf9y2xxzvbf-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/dilxc8d21dlqvzh3lgia4m7xppkr23sh-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/dilxc8d21dlqvzh3lgia4m7xppkr23sh-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/dilxc8d21dlqvzh3lgia4m7xppkr23sh-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/wi0ngrw2ikfyhbr01idkigf9y2xxzvbf-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/wi0ngrw2ikfyhbr01idkigf9y2xxzvbf-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/wi0ngrw2ikfyhbr01idkigf9y2xxzvbf-python3.13-pluggy-1.5.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/dilxc8d21dlqvzh3lgia4m7xppkr23sh-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/dilxc8d21dlqvzh3lgia4m7xppkr23sh-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/dilxc8d21dlqvzh3lgia4m7xppkr23sh-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: PIL._imaging, _cffi_backend, _brotli, PIL._imagingmath (total: 4)
/nix/store/5nvrzr8d1f9fyyzdhsmhwd2xsrf8zq79-pytest-check-hook/nix-support/setup-hook: line 23: 72821 Segmentation fault: 11  /nix/store/1a8xg8l3m67hxinxzzcsak9736qm9vsf-python3-3.13.3/bin/python3.13 "${flagsArray[@]}"</pre>
