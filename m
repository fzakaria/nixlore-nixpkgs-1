From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pymol
Date: Tue, 13 Aug 2024 13:08:57 +0000
Message-ID: <334382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334382
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pymol*

### Build log
```nix
error: builder for '/nix/store/gg8pqrzsw5bnmwpwdby41cb2yn5jd9xh-pymol-3.0.0.drv' failed with exit code 2;
       last 20 log lines:
       > ============================= test session starts ==============================
       > platform linux -- Python 3.12.4, pytest-8.2.2, pluggy-1.5.0
       > rootdir: /build/source/testing
       > configfile: pytest.ini
       > testpaths: tests
       > collected 979 items / 1 error / 8 deselected / 971 selected                    
       >
       > ==================================== ERRORS ====================================
       > __________________ ERROR collecting tests/system/pymolwin.py ___________________
       > ImportError while importing test module '/build/source/testing/tests/system/pymolwin.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > tests/system/pymolwin.py:10: in <module>
       >     from distutils.spawn import find_executable
       > E   ModuleNotFoundError: No module named 'distutils'
       > =========================== short test summary info ============================
       > ERROR tests/system/pymolwin.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ======================== 8 deselected, 1 error in 3.66s ========================
       > /nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/gg8pqrzsw5bnmwpwdby41cb2yn5jd9xh-pymol-3.0.0.drv'.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@natsukium @samlich

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334382
