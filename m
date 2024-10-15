From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.jemalloc
Date: Tue, 15 Oct 2024 02:47:44 +0000
Message-ID: <348660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348660
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pkgsLLVM.jemalloc

### Build log
```
jemalloc> === test/unit/psset ===
jemalloc> test_empty (non-reentrant): pass
jemalloc> test/test.sh: line 34: 12992 Segmentation fault      (core dumped) $JEMALLOC_TEST_PREFIX ${t} /build/jemalloc-5.3.0/ /build/jemalloc-5.3.0/
jemalloc> Test harness error: test/unit/psset w/ MALLOC_CONF=""
jemalloc> Use prefix to debug, e.g. JEMALLOC_TEST_PREFIX="gdb --args" sh test/test.sh test/unit/psset
jemalloc> make: *** [Makefile:679: check_unit] Error 1
```
### Additional context

Likely https://github.com/jemalloc/jemalloc/issues/2408

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/348660
