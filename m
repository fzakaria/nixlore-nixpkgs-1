From: "Jatsekku" <Jatsekku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kikit
Date: Sun, 07 Jul 2024 09:27:31 +0000
Message-ID: <325220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325220
X-GitHub-Login: Jatsekku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix shell nixpkgs#kikit`

### Build log
Fails:
```
error: builder for '/nix/store/5ja7anmz71f23rp6ppmrg7l61mn89642-python3.11-shapely-1.8.5.drv' failed with exit code 1;
       last 10 log lines:
       >
       > tests/test_hash.py::test_collection
       >   /nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/python.py:199: PytestReturnNotNoneWarning: Expected None, but tests/test_hash.py::test_collection returned True, which will be an error in a future version of pytest.  Did you mean to use `assert` instead of `return`?
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_parallel_offset.py::OperationsTestCase::test_parallel_offset_linestring - AssertionError: <shapely.geometry.linestring.LineString object at 0x7ffef29...
       > ======= 1 failed, 486 passed, 1 skipped, 2 xfailed, 13 warnings in 0.78s =======
       > /nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/5ja7anmz71f23rp6ppmrg7l61mn89642-python3.11-shapely-1.8.5.drv'.
error: 1 dependencies of derivation '/nix/store/qrcf42xhn8vw39gakl543kxp56f76c5d-kikit-1.5.0.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@jfly @matusf

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325220
