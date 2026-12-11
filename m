From: "gncnpk" <gncnpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] iis-honeypot: init at 1.0.1
Date: Fri, 11 Dec 2026 19:35:55 +0000
Message-ID: <600976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600976
X-GitHub-Login: gncnpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211193555.yCetTHC0M7ZElyyzXI3ZZWkS_OboeYxChB4QozypYgc@z>

New package iis-honeypot 1.0.1, low-interaction IIS honeypot for defensive research and detection.

Upstream: https://github.com/gncnpk/nemesiis-honeypot
License: MIT
Maintainer: myself, upstream author, added to maintainer list in this PR.

Emulates a default IIS site, no Windows/.NET/code execution, logs JSON, flags likely exploit attempts, reporting off by default. Python standard library only, wrapper around script, image/config/man installed.

Disclosure: package definition was prepared with AI assistance and reviewed by me. I am responsible for the submission and will maintain the package.

Tested via upstream Nix flake CI, PyPI install, and other distro package builds. No local Nix workstation, nixpkgs-review/ofborg requested.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600976
base-commit: bccbeb6eee406ef02ec26bbcdcb564302e959ad1
