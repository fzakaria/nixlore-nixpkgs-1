From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.more-itertools
Date: Sat, 19 Oct 2024 21:28:34 +0000
Message-ID: <349870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349870
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python310Packages.gtts

### Build log
```
error: builder for '/nix/store/xhvdfajzwrry8dq6ng5zg81asj1xpg72-python3.10-more-itertools-10.3.0.drv' failed with exit code 1;
last 10 log lines:
       > tests/test_more.py::ZipEqualTest::test_unequal_lists
       > tests/test_more.py::ZipEqualTest::test_unequal_lists
       > tests/test_more.py::ZipEqualTest::test_unequal_lists
       >   /build/more-itertools-10.3.0/more_itertools/more.py:1695: DeprecationWarning: zip_equal will be removed in a future version of more-itertools. Use the builtin zip function with strict=True instead.
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_more.py::CallbackIterTests::test_exception - RuntimeError: Function has not yet completed
       > ============ 1 failed, 646 passed, 1 skipped, 5 warnings in 36.23s =============
       For full logs, run 'nix log /nix/store/xhvdfajzwrry8dq6ng5zg81asj1xpg72-python3.10-more-itertools-10.3.0.drv'.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

No idea who to tell for this. Will came back to this.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349870
