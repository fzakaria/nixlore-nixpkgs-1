From: "Louis2747" <Louis2747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: fails to launch on x86 linux
Date: Mon, 24 Feb 2025 11:37:25 +0000
Message-ID: <384743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384743
X-GitHub-Login: Louis2747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

````
element-desktop
zsh: segmentation fault (core dumped)  element-desktop
````

### Steps to reproduce

run `element-desktop`

### Expected behaviour

element launching

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm using Wayland

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-rc3, NixOS, 25.05 (Warbler), 25.05beta756938.32fb99ba93fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/louis2747/.config/nix/nix.conf:/home/louis2747/.config/kdedefaults/nix/nix.conf:/nix/store/mh8namfh06vj03954ngvb41gk4kvmfgl-plasma-workspace-6.3.1/etc/xdg/nix/nix.conf:/nix/store/q337sc8nbqjn0vxsz5nzrz5ajarhp48j-kglobalacceld-6.3.1/etc/xdg/nix/nix.conf:/nix/store/niq4cvdxz7wkfi397i5cr0pks5zlv80c-baloo-6.11.0/etc/xdg/nix/nix.conf:/nix/store/mh8namfh06vj03954ngvb41gk4kvmfgl-plasma-workspace-6.3.1/etc/xdg/nix/nix.conf:/nix/store/q337sc8nbqjn0vxsz5nzrz5ajarhp48j-kglobalacceld-6.3.1/etc/xdg/nix/nix.conf:/nix/store/niq4cvdxz7wkfi397i5cr0pks5zlv80c-baloo-6.11.0/etc/xdg/nix/nix.conf:/home/louis2747/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/louis2747/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/louis2747/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/louis2747/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/louis2747/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@Ma27 @fadenb @mguentner @Ralith @dali99 @NickCao @teutat3s 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384743
