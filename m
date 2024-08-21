From: "GGORG0" <GGORG0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bat-extras.batdiff
Date: Wed, 21 Aug 2024 11:36:28 +0000
Message-ID: <336312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336312
X-GitHub-Login: GGORG0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *bat-extras.batdiff*

### Build log
```
error: builder for '/nix/store/5khnbkiiys0kr98zb11m5apy7vixk930-batdiff-2024.02.12.drv' failed with exit code 2;
       last 10 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: checkPhase
       > --------------------------------------------------------------------------------
       > | Test Suite: batdiff                                                          |
       > --------------------------------------------------------------------------------
       > [FAIL] version              :: Mismatched STDERR snapshot.
       >
       > Totals:
       >     PASS: 0 / 1
       >     FAIL: 1 / 1
       For full logs, run 'nix log /nix/store/5khnbkiiys0kr98zb11m5apy7vixk930-batdiff-2024.02.12.drv'.

$ nix log /nix/store/5khnbkiiys0kr98zb11m5apy7vixk930-batdiff-2024.02.12.drv

warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/5khnbkiiys0kr98zb11m5apy7vixk930-batdiff-2024.02.12.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/k43djnn6wrc88hkdn51l8hg48bngxqyi-bat-extras-2024.02.12
source root is bat-extras-2024.02.12
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in bin/batdiff
bin/batdiff: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4bj2kxdm1462fzcc>
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
--------------------------------------------------------------------------------
| Test Suite: batdiff                                                          |
--------------------------------------------------------------------------------
[FAIL] version              :: Mismatched STDERR snapshot.

Totals:
    PASS: 0 / 1
    FAIL: 1 / 1
```
### Notify maintainers

@bbigras

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240809.5e0ca22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336312
