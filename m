From: "n-marci" <n-marci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bibata-cursors-translucent
Date: Mon, 17 Feb 2025 21:51:22 +0000
Message-ID: <382952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382952
X-GitHub-Login: n-marci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Try to install bibata-cursors-translucent
`nix shell nixpkgs#bibata-cursors-translucent`
2. Get build error
```
error: builder for '/nix/store/xk8idnl1vjgb4qkcpikff7j6yvf5vicb-bibata-cursors-translucent-1.1.2.drv' failed with exit code 1;
       last 24 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/fg03fvr0syh4v3dgdpnpqaw101bp4s7i-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2
       > checking for references to /build/ in /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2...
       > patching script interpreter paths in /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2
       > ERROR: noBrokenSymlinks: the symlink /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/diamond_cross is reflexive /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/diamond_cross
       > ERROR: noBrokenSymlinks: the symlink /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/draft_large points to a missing target /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/daft
       > ERROR: noBrokenSymlinks: the symlink /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/ew-resize points to a missing target /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/side_hor
       > ERROR: noBrokenSymlinks: the symlink /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/diamond_cross is reflexive /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/diamond_cross
       > ERROR: noBrokenSymlinks: the symlink /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/draft_large points to a missing target /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/daft
       > ERROR: noBrokenSymlinks: the symlink /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/ew-resize points to a missing target /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/side_hor
       > ERROR: noBrokenSymlinks: the symlink /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/diamond_cross is reflexive /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/diamond_cross
       > ERROR: noBrokenSymlinks: the symlink /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/draft_large points to a missing target /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/daft
       > ERROR: noBrokenSymlinks: the symlink /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/ew-resize points to a missing target /nix/store/ym11kvgv8yiid9qnjsaq7frqns2h3sfx-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/side_hor
       > ERROR: noBrokenSymlinks: found 6 dangling symlinks and 3 reflexive symlinks
       For full logs, run 'nix log /nix/store/xk8idnl1vjgb4qkcpikff7j6yvf5vicb-bibata-cursors-translucent-1.1.2.drv'.
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288982945

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/fg03fvr0syh4v3dgdpnpqaw101bp4s7i-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2
checking for references to /build/ in /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2...
patching script interpreter paths in /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2
ERROR: noBrokenSymlinks: the symlink /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/ew-resize points to a missing target: /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/side_hor
ERROR: noBrokenSymlinks: the symlink /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/diamond_cross is reflexive
ERROR: noBrokenSymlinks: the symlink /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/draft_large points to a missing target: /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Tinted/cursors/daft
ERROR: noBrokenSymlinks: the symlink /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/diamond_cross is reflexive
ERROR: noBrokenSymlinks: the symlink /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/ew-resize points to a missing target: /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/side_hor
ERROR: noBrokenSymlinks: the symlink /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/draft_large points to a missing target: /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Ghost/cursors/daft
ERROR: noBrokenSymlinks: the symlink /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/draft_large points to a missing target: /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/daft
ERROR: noBrokenSymlinks: the symlink /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/ew-resize points to a missing target: /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/side_hor
ERROR: noBrokenSymlinks: the symlink /nix/store/247ymnrwsrllbsh24w0605dsim0cjfbj-bibata-cursors-translucent-1.1.2/share/icons/Bibata_Spirit/cursors/diamond_cross is reflexive
ERROR: noBrokenSymlinks: found 6 dangling symlinks and 3 reflexive symlinks
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05.20250210.64e75cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/zbvf6xwri9kvf42xl3vai3mx8jry6ax8-source`

### Notify maintainers

@AdsonCicilioti 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/382952
