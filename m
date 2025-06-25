From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pypy
Date: Wed, 25 Jun 2025 15:59:28 +0000
Message-ID: <419942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419942
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A pypy

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300638168

### Relevant log output
```console
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_pwdgrp_cffi.pypy-73.so
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_pypy_util_cffi_inner.pypy-73.so
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_audioop_cffi.o
patchelf: wrong ELF type
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_curses_cffi.pypy-73.so
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_pypy_util_cffi_inner.o
patchelf: wrong ELF type
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_resource_cffi.o
patchelf: wrong ELF type
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_tkinter/tklib_cffi.pypy-73.so
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_tkinter/__pycache__/_cffi__g6a04c2a5x60a76107.pypy-73.so
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_tkinter/__pycache__/_tkinter/__pycache__/_cffi__g6a04c2a5x60a76107.o
patchelf: wrong ELF type
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_tkinter/tklib_cffi.o
patchelf: wrong ELF type
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_syslog_cffi.o
patchelf: wrong ELF type
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_pypy_openssl.pypy-73.so
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_gdbm_cffi.pypy-73.so
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_pypy_openssl.o
patchelf: wrong ELF type
shrinking /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/pypy-c
checking for references to /build/ in /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19...
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
stripping (with command strip and flags -S -p) in  /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/lib /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/bin
rewriting symlink /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/include/pypy2.7 to be relative to /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19
rewriting symlink /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/lib/pypy2.7 to be relative to /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19
rewriting symlink /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/bin/pypy to be relative to /nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19
Running phase: installCheckPhase
Testing whether we can import modules
Traceback (most recent call last):
  File "<module>", line 1, in <module>
  File "/nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib-python/2.7/sqlite3/__init__.py", line 24, in <module>
    from dbapi2 import *
  File "/nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib-python/2.7/sqlite3/dbapi2.py", line 28, in <module>
    from _sqlite3 import *
  File "/nix/store/61sc08f8ai15y7zs50n4qk0rmrs1wqfc-pypy-7.3.19/pypy-c/lib_pypy/_sqlite3.py", line 51, in <module>
    from _sqlite3_cffi import ffi as _ffi, lib as _lib
ImportError: No module named _sqlite3_cffi
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250622.c7ab752`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0+1`
 - nixpkgs: `/nix/store/qvzh8safmlwl7akk3ffgx1mjw8hs2w76-source`

### Notify maintainers

@andersk @FliegendeWurst

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419942
