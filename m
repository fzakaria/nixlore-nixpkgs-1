From: "oliver9345" <oliver9345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: blender/python3.11-openusd
Date: Tue, 05 Nov 2024 15:32:31 +0000
Message-ID: <353861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353861
X-GitHub-Login: oliver9345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build blender

### Build log
```
error: builder for '/nix/store/kwq8p25b3hawxphw8lk8n03l1g2mqnmf-python3.11-openusd-24.08.drv' failed with exit code 1;
       last 25 log lines:
       > Hunk #1 succeeded at 20 (offset -17 lines).
       > Hunk #2 succeeded at 39 (offset -17 lines).
       > Hunk #3 succeeded at 47 (offset -17 lines).
       > patching file pxr/imaging/plugin/hdEmbree/context.h
       > Hunk #1 succeeded at 14 (offset -17 lines).
       > patching file pxr/imaging/plugin/hdEmbree/mesh.cpp
       > Hunk #1 succeeded at 203 (offset -17 lines).
       > patching file pxr/imaging/plugin/hdEmbree/mesh.h
       > Hunk #1 succeeded at 15 (offset -17 lines).
       > patching file pxr/imaging/plugin/hdEmbree/meshSamplers.h
       > Hunk #1 succeeded at 12 (offset -17 lines).
       > patching file pxr/imaging/plugin/hdEmbree/pch.h
       > Hunk #1 FAILED at 151.
       > 1 out of 1 hunk FAILED -- saving rejects to file pxr/imaging/plugin/hdEmbree/pch.h.rej
       > patching file pxr/imaging/plugin/hdEmbree/renderDelegate.h
       > Hunk #1 succeeded at 14 (offset -17 lines).
       > patching file pxr/imaging/plugin/hdEmbree/renderParam.h
       > Hunk #1 succeeded at 11 (offset -17 lines).
       > patching file pxr/imaging/plugin/hdEmbree/renderer.cpp
       > Hunk #1 succeeded at 636 (offset -14 lines).
       > Hunk #2 succeeded at 976 (offset -14 lines).
       > patching file pxr/imaging/plugin/hdEmbree/renderer.h
       > Hunk #1 succeeded at 15 (offset -17 lines).
       > patching file pxr/imaging/plugin/hdEmbree/testenv/testHdEmbree.cpp
       > Hunk #1 succeeded at 23 (offset -17 lines).
       For full logs, run 'nix log /nix/store/kwq8p25b3hawxphw8lk8n03l1g2mqnmf-python3.11-openusd-24.08.drv'.
error: 1 dependencies of derivation '/nix/store/50bzywiz9hpxckyd3fk18zypzf5wgfb1-blender-4.2.3.drv' failed to build
```
### Additional context

Just attempting to install blender separately.

### Notify maintainers

@ShaddyDC

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241102.7ffd9ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/zq2axpgzd5kykk1v446rkffj3bxa2m2h-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353861
