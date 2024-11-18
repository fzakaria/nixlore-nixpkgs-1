From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre
Date: Mon, 18 Nov 2024 14:55:06 +0000
Message-ID: <356981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356981
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `calibre`

## Build log

Build Log
```
======================================================================
FAIL: test_imaging (calibre.test_build.BuildTest.test_imaging)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/calibre-7.20.0/src/calibre/test_build.py", line 449, in test_imaging
    self.assertIn(line.strip(), out)
AssertionError: '--- WEBP Transparency support ok' not found in '--------------------------------------------------------------------\nPillow 11.0.0\nPython 3.12.7 (main, Oct  1 2024, 02:05:46) [GCC 13.3.0]\n--------------------------------------------------------------------\nPython executable is /nix/store/a9jk0rzx8hnjjb7w6bfyvywrg02igg3y-python3-3.12.7-env/bin/python3.12\nEnvironment Python files loaded from /nix/store/a9jk0rzx8hnjjb7w6bfyvywrg02igg3y-python3-3.12.7-env\nSystem Python files loaded from /nix/store/imz4prdh762l7jvwak2s7pqpq6hy5fyy-python3-3.12.7\n--------------------------------------------------------------------\nPython Pillow modules loaded from /nix/store/a9jk0rzx8hnjjb7w6bfyvywrg02igg3y-python3-3.12.7-env/lib/python3.12/site-packages/PIL\nBinary Pillow modules loaded from /nix/store/a9jk0rzx8hnjjb7w6bfyvywrg02igg3y-python3-3.12.7-env/lib/python3.12/site-packages/PIL\n--------------------------------------------------------------------\n--- PIL CORE support ok, compiled for 11.0.0\n*** TKINTER support not installed\n--- FREETYPE2 support ok, loaded 2.13.3\n--- LITTLECMS2 support ok, loaded 2.16\n--- WEBP support ok, loaded 1.4.0\n--- JPEG support ok, compiled for libjpeg-turbo 3.0.4\n--- OPENJPEG (JPEG2000) support ok, loaded 2.5.2\n--- ZLIB (PNG/ZIP) support ok, loaded 1.3.1\n--- LIBTIFF support ok, loaded 4.7.0\n--- RAQM (Bidirectional Text) support ok, loaded 0.10.2\n--- LIBIMAGEQUANT (Quantization method) support ok, loaded 4.2.2\n--- XCB (X protocol) support ok\n--------------------------------------------------------------------\n'

----------------------------------------------------------------------
Ran 337 tests in 45.521s

FAILED (failures=1, skipped=9)
```
## Additional context

Happens on Linux (both x86_64 and aarch64) according to https://zh.fail.

## Notify maintainers

@pSub

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356981
