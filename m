From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pylink-square
Date: Tue, 16 Jul 2024 12:56:32 +0000
Message-ID: <327645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327645
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pylink-square*

### Build log

```
       > E       AttributeError: 'TestLibrary' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?
       >
       > tests/unit/test_library.py:988: AttributeError
       > =========================== short test summary info ============================
       > FAILED tests/unit/test_library.py::TestLibrary::test_linux_dl_oserror - AttributeError: 'TestLibrary' object has no attribute 'assertEquals'. Did y...
       > FAILED tests/unit/test_library.py::TestLibrary::test_linux_dl_unavailable - AttributeError: 'TestLibrary' object has no attribute 'assertEquals'. Did y...
       > FAILED tests/unit/test_library.py::TestLibrary::test_linux_glibc_unavailable - AttributeError: 'TestLibrary' object has no attribute 'assertEquals'. Did y...
       > ================= 3 failed, 436 passed, 3 deselected in 1.45s ==================
```

### Additional context

Probably due to the recent nixpkgs switch to Python 3.12.

### Notify maintainers

Ping @jollheef 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240714.693bc46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/home/sam/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327645
