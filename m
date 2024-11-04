From: "radek-stasta" <radek-stasta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11-openusd-24.08.drv
Date: Mon, 04 Nov 2024 08:06:04 +0000
Message-ID: <353598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353598
X-GitHub-Login: radek-stasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
I just updated flake of my working system to current version of nixpkgs unstable and tried to rebuild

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
error: 1 dependencies of derivation '/nix/store/1824la3063y8vv16x5pn3i9brcsmkk2x-blender-4.2.3-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h11yzm9qz640dyc4mz37clkr7i02qwaf-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wk9ycdfqch3f4qi2h2axaghdalx2mf66-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b740r29swf859i0i7p2d5lb1bkrz5pwq-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a4gv29jx6bv0ni8anq0hvxnfcb7c9x3n-unit-home-manager-rstasta.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8wnszj7mcisvb1jb41z4rbqw1zrfn77b-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3dldrsyv8a4z9x797j2imrjpaa13gl88-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1py75gvi309y20ikmfpq0694p4wrqxvg-nixos-system-nixos-24.11.20241102.7ffd9ae.drv' failed to build
```

### Additional context

No changes in configuration

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353598
