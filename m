From: "fchaix" <fchaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gruvbox-plus-icons: dead links for some icons
Date: Sun, 09 Mar 2025 20:22:56 +0000
Message-ID: <388522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388522
X-GitHub-Login: fchaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Installing fails due to broken links (see logs).

### Steps to reproduce

```
{ config, pkgs, ... }:
{
# (...)    
    iconTheme = {
      package = pkgs.gruvbox-plus-icons;
      name = "Gruvbox-Plus-Dark";
    };
# (...)
}

```

imported in my config via home-manager.

### Expected behaviour

Install without breaking :)

### Screenshots

_No response_

### Relevant log output

```console
building Nix...
building the system configuration...
these 8 derivations will be built:
  /nix/store/0sg004h175q2gcy3zy1bivbmi3ycfysr-gruvbox-plus-icons-5.5.0.drv
  /nix/store/pg1kagm3ksip50dyq0zsbm4077yarjfk-home-manager-path.drv
  /nix/store/a6wgkkczxm7sdank7k2vg8gzwfafqn7z-activation-script.drv
  /nix/store/75ad2ypdc4hvbpys3xfp36z9h77lny6v-home-manager-generation.drv
  /nix/store/87cgq294l6ihk636w2l8j28bxi522rwx-unit-home-manager-ego.service.drv
  /nix/store/3ladhqj2mqi16b84n73q82nycs0jx6fk-system-units.drv
  /nix/store/dw9fb5463r94n7bw6q6ildz918z0ciy0-etc.drv
  /nix/store/y2x8h3fa65pf3hvc25vfnmkfyshlrj22-nixos-system-nixpad-25.05beta764203.36fd87baa908.drv
building '/nix/store/0sg004h175q2gcy3zy1bivbmi3ycfysr-gruvbox-plus-icons-5.5.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/5l8xh48kj3726r3gpx2jy1qx273i9zls-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
gtk-update-icon-cache: Cache file created successfully.
Running phase: dropIconThemeCache
Running phase: fixupPhase
Symlinking parent icon themes...
  theme: Gruvbox-Plus-Dark
    parent: breeze-dark -> /nix/store/wb9kkdhl821qmy6sxjylm23wr4l015p9-breeze-icons-5.116.0/share/icons/breeze-dark
    parent:  hicolor    -> 
shrinking RPATHs of ELF executables and libraries in /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0
checking for references to /build/ in /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0...
patching script interpreter paths in /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/input_device_settings-symbolic.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/mouse-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/preferences-system-windows-move-symbolic.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/preferences-system-windows-actions-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/roccat-symbolic.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/mouse-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/wacom-symbolic.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/tablet-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/kmousetool-symbolic.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/mouse-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/gnome-wacom-symbolic.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/tablet-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/fma-config-tool-symbolic.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/symbolic/caja-actions-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/wacom.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/tablet.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/roccat.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/mouse.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/input_device_settings.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/mouse.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/gnome-wacom.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/tablet.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/kmousetool.svg points to a missing target: /nix/store/mkr9pwy4a2s5ypvrz91kczg7234dg0qb-gruvbox-plus-icons-5.5.0/share/icons/Gruvbox-Plus-Dark/apps/16/mouse.svg
ERROR: noBrokenSymlinks: found 12 dangling symlinks and 0 reflexive symlinks
error: builder for '/nix/store/0sg004h175q2gcy3zy1bivbmi3ycfysr-gruvbox-plus-icons-5.5.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/pg1kagm3ksip50dyq0zsbm4077yarjfk-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/75ad2ypdc4hvbpys3xfp36z9h77lny6v-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/87cgq294l6ihk636w2l8j28bxi522rwx-unit-home-manager-ego.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3ladhqj2mqi16b84n73q82nycs0jx6fk-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dw9fb5463r94n7bw6q6ildz918z0ciy0-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y2x8h3fa65pf3hvc25vfnmkfyshlrj22-nixos-system-nixpad-25.05beta764203.36fd87baa908.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05beta764203.36fd87baa908`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@eureka-cpu 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/388522
