From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop : unsupported key ring, the database cannot be opened
Date: Wed, 11 Jun 2025 06:05:14 +0000
Message-ID: <415765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415765
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After updating this evening, after a reboot, I face an issue with Electron apps. When I launch it, I get a warning window saying something like "your system has an unsupported key ring, the database cannot be opened." And it points to this page : https;//www.electronjs.org/docs/latest/api/safe-storage#safestoragegetselectedstoragebackend-linux

![Image](https://github.com/user-attachments/assets/c4dc17cc-9a26-4c5b-bfcc-b75bb4841921)

As I'm using Cosmic, I reported this issue here also https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2960628978

### Steps to reproduce

After last yesterday evening update,
Launch element-desktop app,
Get this warning message

### Expected behaviour

App should start as usual

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250606.70c74b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/thatoo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/thatoo/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/thatoo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/thatoo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/thatoo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7wv7x01fjp05n40yb263wlrm0hvhzbyn-lix-2.93.0/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/x1lsj3bnjq6n909mjsnr6maf632bg41m-source`
```

### Notify maintainers

@Ma27 @fadenb @mguentner @dali99 @NickCao @teutat3s

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415765
