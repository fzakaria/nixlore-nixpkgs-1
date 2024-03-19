From: "ilovethensa" <ilovethensa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waybar
Date: Tue, 19 Mar 2024 20:35:00 +0000
Message-ID: <297261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297261
X-GitHub-Login: ilovethensa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build waybar

### Build log

```
error: builder for '/nix/store/wp5d5205rv1kdz2rrz4jgknqjy6y2pm5-waybar-0.10.0.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency libudev found: YES 255
       > Run-time dependency libevdev found: YES 1.13.1
       > Run-time dependency libmpdclient found: YES 2.22
       > Run-time dependency xkbregistry found: YES 1.5.0
       > Run-time dependency jack found: YES 1.9.22
       > Run-time dependency wireplumber-0.4 found: NO (tried pkgconfig)
       >
       > meson.build:95:17: ERROR: Dependency "wireplumber-0.4" not found, tried pkgconfig
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/wp5d5205rv1kdz2rrz4jgknqjy6y2pm5-waybar-0.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/j7gcpk6ndfmkyiaxmj8bx6pxs119r1kd-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2kdia2ixxgvl78wjfhvk449s1vv840ax-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fm3vxrcdklkzg6kbm3sknfn4yckzwf75-waybar-0.10.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1gv4qvhv0xgr806jalndx0n5x2y61msw-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zpm421a18kgvvb1rmhkj6r463k3m38ax-unit-home-manager-tht.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jp1lqxbh4ixf7rgzk3qn66lbql6dd6qh-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k2i1jl9snvrzrhy85bxxz3wpz6h3kgkp-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m36lqnrw09xp662rn7bcqkaj6d7ag473-nixos-system-desktop-24.05.20240319.b06025f.drv' failed to build
```

### Additional context

im on rev `c75037bbf9093a2acb617804ee46320d6d1fea5a` of nixpkgs

### Notify maintainers

@FlorianFranzen
@jtbx
@lovesegfault
@minijackson
@rodrgz
@synthetica
@khaneliman

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1-cachyos, NixOS, 24.05 (Uakari), 24.05.20240316.c75037b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297261
