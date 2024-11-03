From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onionshare: can't start
Date: Sun, 03 Nov 2024 09:38:26 +0000
Message-ID: <353318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353318
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
onionshare-cli crashes when start

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `onionshare-cli`

### Expected behavior
onionshare-cli should be show something

### Additional context
Log
```
Traceback (most recent call last):
  File "/nix/store/n4yff6xy56dr5i7jin4nvwn013gischz-onionshare-cli-2.6.2/bin/.onionshare-cli-wrapped", line 6, in <module>
    from onionshare_cli import main
  File "/nix/store/n4yff6xy56dr5i7jin4nvwn013gischz-onionshare-cli-2.6.2/lib/python3.12/site-packages/onionshare_cli/__init__.py", line 29, in <module>
    from .common import Common, CannotFindTor
  File "/nix/store/n4yff6xy56dr5i7jin4nvwn013gischz-onionshare-cli-2.6.2/lib/python3.12/site-packages/onionshare_cli/common.py", line 32, in <module>
    from pkg_resources import resource_filename
ModuleNotFoundError: No module named 'pkg_resources'
```
### Notify maintainers

@bbjubjub2494

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241029.4e9ddbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/z7nwbkp1kqj9502mzlqaxy9ijgxz9sah-source`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353318
