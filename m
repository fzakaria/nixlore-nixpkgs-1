From: "weiwen99" <weiwen99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deepin-ocr-plugin-manager-unstable build failed
Date: Tue, 30 Jan 2024 07:05:19 +0000
Message-ID: <284941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284941
X-GitHub-Login: weiwen99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
```
sudo nixos-rebuild switch --upgrade
```

### Expected behavior
build and upgrade successfully.

### Screenshots
```
building the system configuration...
error: builder for '/nix/store/zwjchvzk60rzv1r07r918ikplr889bgk-ncnn-20231027.drv' failed with exit code 1;
       last 10 log lines:
       > -- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
       > -- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
       > -- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
       > -- Performing Test COMPILER_HAS_DEPRECATED_ATTR
       > -- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
       > -- Found OpenMP_C: -fopenmp (found version "4.5")
       > -- Found OpenMP_CXX: -fopenmp (found version "4.5")
       > -- Found OpenMP: TRUE (found version "4.5")
       > Building with OpenMP
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/zwjchvzk60rzv1r07r918ikplr889bgk-ncnn-20231027.drv'.
error: 1 dependencies of derivation '/nix/store/ayvaygi2kp5cizdyap1bys6m0snlpk3g-deepin-ocr-plugin-manager-unstable-2023-07-10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wnmqlnzxbs2061kahcvgw8xjl9w6rqml-deepin-image-viewer-6.0.2.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-android-studio-stable-2023.1.1.28-unwrapped.drv-0/android-studio/plugins': Directory not empty
error: 1 dependencies of derivation '/nix/store/b6iqaxvfdsq1xi31pfffm2v3r8rfx8fk-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/076gfbz5kvip1wrvk5hsxmgmygk5bmay-nixos-system-nixos-24.05.20240127.c002c6a.drv' failed to build
```

### Additional context

### Notify maintainers
@teams.deepin.members @wineee 
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284941
