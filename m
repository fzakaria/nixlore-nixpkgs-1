From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.playwright-stealth: 1.0.6-unstable-2023-09-11 -> 2.0.0
Date: Sun, 06 Jul 2025 11:21:37 +0000
Message-ID: <422914.c3041336799@nixpkgs.nixlore.dev>
In-Reply-To: <422914@nixpkgs.nixlore.dev>
References: <422914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422914#issuecomment-3041336799
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422914`
Commit: `6d0e7664f9400d406abb2cc6c078cb27372a412a`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- lacus
- lacus.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist

  :white_check_mark: 4 packages built:

- python312Packages.playwright-stealth
- python312Packages.playwright-stealth.dist
- python313Packages.playwright-stealth
- python313Packages.playwright-stealth.dist

---

Error logs: `x86_64-linux`

python312Packages.playwrightcapture
<pre>Check whether the following modules can be imported: playwrightcapture
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/5k8k4568lx6vr8xpr3vpq6l34p8gv9ds-python3.12-playwrightcapture-1.29.1/lib/python3.12/site-packages/playwrightcapture/__init__.py", line 1, in <module>
    from .capture import Capture  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5k8k4568lx6vr8xpr3vpq6l34p8gv9ds-python3.12-playwrightcapture-1.29.1/lib/python3.12/site-packages/playwrightcapture/capture.py", line 34, in <module>
    from playwright_stealth import stealth_async, StealthConfig  # type: ignore[attr-defined]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ImportError: cannot import name 'stealth_async' from 'playwright_stealth' (/nix/store/c524xv30246i5m11g7iyrz0jdqs9nkps-python3.12-playwright-stealth-2.0.0/lib/python3.12/site-packages/playwright_stealth/__init__.py)</pre>

python313Packages.playwrightcapture
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/4wbm7y8pip04c36jw11i7gfs48p6w9v6-python3.13-playwrightcapture-1.29.1/lib/python3.13/site-packages/playwrightcapture/__init__.py", line 1, in <module>
    from .capture import Capture  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4wbm7y8pip04c36jw11i7gfs48p6w9v6-python3.13-playwrightcapture-1.29.1/lib/python3.13/site-packages/playwrightcapture/capture.py", line 34, in <module>
    from playwright_stealth import stealth_async, StealthConfig  # type: ignore[attr-defined]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ImportError: cannot import name 'stealth_async' from 'playwright_stealth' (/nix/store/rkzigmrfk95zv2apnfhc843zpzqq154y-python3.13-playwright-stealth-2.0.0/lib/python3.13/site-packages/playwright_stealth/__init__.py)</pre>
