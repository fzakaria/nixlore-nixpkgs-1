From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] various: mark broken on darwin
Date: Fri, 27 Jun 2025 07:34:57 +0000
Message-ID: <420458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420458
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **chez-mit: mark broken on darwin**
- **python3Packages.pymonctl: mark broken on darwin**
- **zap-chip-gui: mark broken on darwin**
- **fastnlo-toolkit: mark broken on darwin**
- **lib3270: mark broken on darwin**
- **xteve: mark broken on darwin**
- **apacheHttpdPackages.mod_python: mark broken on darwin**
- **libfilezilla: mark broken on darwin**
- **xlog: mark broken on darwin**

https://hydra.nixos.org/job/nixpkgs/trunk/chez-mit.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/chez-mit.x86_64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.pymonctl.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.pymonctl.x86_64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.pymonctl.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.pymonctl.x86_64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/zap-chip-gui.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.fastnlo-toolkit.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.fastnlo-toolkit.x86_64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.fastnlo-toolkit.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.fastnlo-toolkit.x86_64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/lib3270.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/lib3270.x86_64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/xteve.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/xteve.x86_64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/apacheHttpdPackages.mod_python.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/apacheHttpdPackages.mod_python.x86_64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/libfilezilla.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/libfilezilla.x86_64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/xlog.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/trunk/xlog.x86_64-darwin/all

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420458
base-commit: ce34f10e7180bdae28e8a3b0ab2f8c0ad4383506
