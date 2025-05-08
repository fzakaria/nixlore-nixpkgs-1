From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noBrokenSymlinks when using nordic in home-manager
Date: Thu, 08 May 2025 07:46:52 +0000
Message-ID: <405154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405154
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When using the nordic package build fails and the package cannot be used.

### Steps to reproduce

Set gtk.theme.package in home manager to nordic

### Expected behaviour

It shall build

### Screenshots

_No response_

### Relevant log output

```console
building '/nix/store/gkckl4rp8mrrrmgf9d730qss7zpj5xql-home-manager-path.drv'...
building '/nix/store/zk3l2szwicyl7zs2gbkx605f6n2p80ka-home-manager-path.drv'...
building '/nix/store/02i0dljh3y03h5iqaijrlpsi4n7r4rvf-flattenedGtkTheme.drv'...
error: builder for '/nix/store/02i0dljh3y03h5iqaijrlpsi4n7r4rvf-flattenedGtkTheme.drv' failed with exit code 1;
       last 25 log lines:
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/shade-inactive.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/shade-inactive.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/shade-prelight.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/shade-prelight.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/shade-pressed.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/shade-prelight.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/stick-active.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/stick-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/stick-inactive.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/stick-inactive.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/stick-prelight.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/stick-prelight.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/stick-pressed.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/stick-pressed.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-1-active-shaded.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-1-active.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-1-inactive.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-2-active.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-2-inactive.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-3-active.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-3-inactive.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-4-active.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-4-inactive.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-5-active.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/title-5-inactive.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/title-1-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/top-left-active-shaded.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/top-left-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/top-left-active.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/top-left-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/top-left-inactive.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/top-left-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/top-right-active-shaded.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/top-right-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/top-right-active.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/top-right-active.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bvxapsjhsfj3qidw8bawwf4bggnw3i5b-flattenedGtkTheme/xfwm4/Nordic-bluish-accent-standard-buttons-xhdpi/xfwm4/top-right-inactive.png points to a missing target: /nix/store/Nordic/xfwm4/Nordic-xhdpi/xfwm4/top-right-active.png
       > ERROR: noBrokenSymlinks: found 627 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
       For full logs, run:
         nix log /nix/store/02i0dljh3y03h5iqaijrlpsi4n7r4rvf-flattenedGtkTheme.drv
error: 1 dependencies of derivation '/nix/store/hqsvlphm6qr43wnvn70d5im0i0ba85vn-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4iw5agh6gzlz0j76a8xj1qgbsgfyw9vp-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/af70cz37giwgn7x10h883ccx4hv2bldd-unit-home-manager-aacebedo.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bcgbj626mirqa7y4j8xrjq6s2ymzz8km-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vkb62mgr13j4adwb4g4scxv4ssfina47-etc.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250507.b3582c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/yhc8a0a2mvbp8fp53l57i3d5cnz735fc-source`


### Notify maintainers

@romildo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405154
