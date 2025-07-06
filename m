From: "tellmeY18" <tellmeY18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] semaphoreui: init at v2.19.17
Date: Sun, 06 Jul 2025 09:45:44 +0000
Message-ID: <422896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422896
X-GitHub-Login: tellmeY18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Added semaphoreui package - a modern UI and powerful API for Ansible, Terraform, OpenTofu, PowerShell and other DevOps tools.
Homepage: https://semaphoreui.com/

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [[Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html)](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [[NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [[nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [[package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [[lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [[pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [[linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [[nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [[Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md)](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [[25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md)](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
- [[NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md)](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [[25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md)](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [[pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [[maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422896
base-commit: 385ae7b6a92ac5f1369c9d943dfeb3e85f0dc783
