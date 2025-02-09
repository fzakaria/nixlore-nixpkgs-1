From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kora-icon-theme: 1.6.2 -> 1.6.3
Date: Sun, 09 Feb 2025 23:09:36 +0000
Message-ID: <380754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380754
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.6.2 has a build failure since there was broken symlink, but that was fixed in 1.6.3.

 1.6.2 Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/mngdfq4xbyx82ffmj4s5jll7fjvsmckw-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Symlinking parent icon themes...
  theme: kora-light-panel
    parent: kora	-> /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora
    parent: breeze	-> /nix/store/70xnzn80hxl8b2hggg4ls5zhh754dc60-breeze-icons-5.116.0/share/icons/breeze
    parent: hicolor	-> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
  theme: kora-light
    parent: kora	-> /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora
    parent: breeze	-> /nix/store/70xnzn80hxl8b2hggg4ls5zhh754dc60-breeze-icons-5.116.0/share/icons/breeze
    parent: hicolor	-> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
  theme: kora-pgrey
    parent: kora	-> /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora
    parent: breeze	-> /nix/store/70xnzn80hxl8b2hggg4ls5zhh754dc60-breeze-icons-5.116.0/share/icons/breeze
    parent: hicolor	-> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
  theme: kora
    parent: breeze	-> /nix/store/70xnzn80hxl8b2hggg4ls5zhh754dc60-breeze-icons-5.116.0/share/icons/breeze
    parent: hicolor	-> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
shrinking RPATHs of ELF executables and libraries in /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2
checking for references to /build/ in /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2...
patching script interpreter paths in /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2
ERROR: noBrokenSymlinks: the symlink /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/gtk-home.svg points to a missing target /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/go-home.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/gtg-home.svg points to a missing target /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/go-home.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/stock_home.svg points to a missing target /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/go-home.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/akonadi-phone-home.svg points to a missing target /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/go-home.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/go-home-large.svg points to a missing target /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/go-home.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/kfm_home.svg points to a missing target /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/go-home.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/gohome.svg points to a missing target /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/go-home.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/redhat-home.svg points to a missing target /nix/store/8s3lm47x56imj08cxw7ng7nxblb2k3a6-kora-icon-theme-1.6.2/share/icons/kora/actions/16/go-home.svg
ERROR: noBrokenSymlinks: found 8 dangling symlinks and 0 reflexive symlinks

```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380754
base-commit: f9e486552fc8213d31cadd772fc883789f76199d
