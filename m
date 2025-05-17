From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy27: fix darwin hashes
Date: Sat, 17 May 2025 17:25:17 +0000
Message-ID: <408032.c2888503039@nixpkgs.nixlore.dev>
In-Reply-To: <408032@nixpkgs.nixlore.dev>
References: <408032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408032#issuecomment-2888503039
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pypy-x86_64-darwin> Running phase: installCheckPhase
pypy-x86_64-darwin> Testing whether we can import modules
pypy-x86_64-darwin> Traceback (most recent call last):
pypy-x86_64-darwin>   File "<module>", line 1, in <module>
pypy-x86_64-darwin>   File "/nix/store/gsvmkx2ygi9a2827bml3jadr16bigrz6-pypy-7.3.17/pypy-c/lib-python/2.7/curses/__init__.py", line 15, in <module>
pypy-x86_64-darwin>     from _curses import *
pypy-x86_64-darwin>   File "/nix/store/gsvmkx2ygi9a2827bml3jadr16bigrz6-pypy-7.3.17/pypy-c/lib_pypy/_curses.py", line 9, in <module>
pypy-x86_64-darwin>     from _curses_cffi import ffi, lib
pypy-x86_64-darwin> ImportError: No module named _curses_cffi
