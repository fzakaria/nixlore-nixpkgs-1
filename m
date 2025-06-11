From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bambu-studio: Is it really opensource?
Date: Wed, 11 Jun 2025 10:49:42 +0000
Message-ID: <415821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415821
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Bambu-studio downloads and runs proprietary components and crashes if those components don't work (see: https://github.com/NixOS/nixpkgs/issues/391622)

This to me seems like a violation of its AGPL license.

### Steps to reproduce

Start bambu-studio

It downloads a couple of `.so`s that may or may not work on NixOS into `~/.config/BambuStudio/plugins`


### Expected behaviour

A AGPL licensed program shouldn't come with proprietary components

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

There is a discussion with people trying to work around the problems caused by the unexpected proprietary components https://discourse.nixos.org/t/bambu-studio-any-working-method/62272/1

There is an open BambuStudio issue discussing the potential license violation https://github.com/bambulab/BambuStudio/issues/6037

### System metadata

```
fetching path input 'path:/nix/store/x1lsj3bnjq6n909mjsnr6maf632bg41m-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250606.70c74b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jakob/.config/nix/nix.conf:/nix/store/1pxi3f1rr19shi6d4qd478cank87ihyr-cinnamon-settings-daemon-6.4.3/etc/xdg/nix/nix.conf:/nix/store/1pxi3f1rr19shi6d4qd478cank87ihyr-cinnamon-settings-daemon-6.4.3/etc/xdg/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jakob/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/jakob/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jakob/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jakob/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7wv7x01fjp05n40yb263wlrm0hvhzbyn-lix-2.93.0/share`
 - nixpkgs: `/nix/store/x1lsj3bnjq6n909mjsnr6maf632bg41m-source`
```

### Notify maintainers

@zhaofengli
@dsluijk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415821
