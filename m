From: "dnwe" <dnwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibmcloud-cli: 2.17.0 -> 2.27.0
Date: Fri, 30 Aug 2024 10:25:00 +0000
Message-ID: <338375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338375
X-GitHub-Login: dnwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This pkg hasn't been updated since its initial nixpkgs release at [v2.17.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.17.0). Updating it to the latest available [v2.27.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.27.0), which encompasses the following releases (link to changelogs):

| RELEASE URL                                                                        | DATE       |
| ---------------------------------------------------------------------------------- | ---------- |
| [v2.27.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.27.0) | 2024-07-10 |
| [v2.26.1](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.26.1) | 2024-06-19 |
| [v2.26.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.26.0) | 2024-06-17 |
| [v2.25.1](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.25.1) | 2024-05-31 |
| [v2.25.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.25.0) | 2024-05-16 |
| [v2.24.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.24.0) | 2024-03-25 |
| [v2.23.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.23.0) | 2024-02-05 |
| [v2.22.1](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.22.1) | 2023-12-13 |
| [v2.22.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.22.0) | 2023-12-08 |
| [v2.21.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.21.0) | 2023-10-27 |
| [v2.20.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.20.0) | 2023-09-21 |
| [v2.19.1](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.19.1) | 2023-09-11 |
| [v2.19.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.19.0) | 2023-09-05 |
| [v2.18.0](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.18.0) | 2023-07-26 |
| [v2.17.1](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.17.1) | 2023-06-23 |

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/338375
base-commit: c169763c3087b02a8308e2f8a9bba77c428dcca1
