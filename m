From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: feishin
Date: Thu, 23 Jan 2025 16:14:10 +0000
Message-ID: <376166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376166
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

1. Attempt to build _feishin_ while on latest commit nixos-24.11 flake
2. Failure 
"Electron 31.7.7 Marked as insecure, refusing to evaluate"

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
#nix run nixpkgs/47addd76727f42d351590c905d9d1905ca895b82#feishin


       error: Package ‘electron-31.7.7’ in /nix/store/5kvd3cn4cld24l2cs07m4hw3hwlqq104-source/pkgs/development/tools/electron/binary/generic.nix:37 is marked as insecure, refusing to evaluate.
```

### Additional context

Pulled latest nixos-24.11 commit at time of writing 

`
    'github:NixOS/nixpkgs/47addd76727f42d351590c905d9d1905ca895b82' (2025-01-22)`

Electron 31.7.7 insecure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 24.11 (Vicuna), 24.11.20250115.e24b4c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/jv8c6l3r7lvyxnlhf8h1jl1zhx2rn3mw-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/ci41jxiphqw02kh5371ddbys917d5b67-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/qjs0vfgjq2yyvs7papbisg1lr7h6wpx5-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/jv8c6l3r7lvyxnlhf8h1jl1zhx2rn3mw-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/ci41jxiphqw02kh5371ddbys917d5b67-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/qjs0vfgjq2yyvs7papbisg1lr7h6wpx5-baloo-6.8.0/etc/xdg/nix/nix.conf:/nix/store/jv8c6l3r7lvyxnlhf8h1jl1zhx2rn3mw-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/ci41jxiphqw02kh5371ddbys917d5b67-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/qjs0vfgjq2yyvs7papbisg1lr7h6wpx5-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/h7aaq5877bh62is6ca6bn5dr8bzmcqrs-lix-2.91.1/share`
 - channels(root): `"nixos-23.11"`
 - channels(user): `""`
 - nixpkgs: `/nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source`



### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/376166
