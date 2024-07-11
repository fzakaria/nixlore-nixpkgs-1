From: "dzervas" <dzervas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vimPlugin.deoplete-go
Date: Thu, 11 Jul 2024 00:25:44 +0000
Message-ID: <326220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326220
X-GitHub-Login: dzervas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build vimPlugin.deoplete-go

### Build log
```
error: builder for '/nix/store/krxf03r3ghmlblwzwmsfpmmirlrf7dl5-vimplugin-deoplete-go-2021-03-30.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/build/source/rplugin/python3/deoplete/ujson/setup.py", line 2, in <module>
       >     from setuptools import setup, Extension
       > ModuleNotFoundError: No module named 'setuptools'
       >
       > During handling of the above exception, another exception occurred:
       >
       > Traceback (most recent call last):
       >   File "/build/source/rplugin/python3/deoplete/ujson/setup.py", line 4, in <module>
       >     from distutils.core import setup, Extension
       > ModuleNotFoundError: No module named 'distutils'
       For full logs, run 'nix log /nix/store/krxf03r3ghmlblwzwmsfpmmirlrf7dl5-vimplugin-deoplete-go-2021-03-30.drv'.

```
### Additional context

Yet another python 3.12 distutils breakage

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
GitHub: https://github.com/NixOS/nixpkgs/issues/326220
