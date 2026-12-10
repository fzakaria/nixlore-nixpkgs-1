From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bombsquad: 1.8.6 -> 1.8.10; update hashes for all platforms in updateScript
Date: Thu, 10 Dec 2026 10:05:29 +0000
Message-ID: <600263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600263
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210100529.r6rtXW0E69Pcqdkuhik3ibEX6u02tVsQ60Eyk92x0Fc@z>

This updates Bombsquad from 1.8.6 to 1.8.10.
Changelog: https://ballistica.net/downloads?display=changelog

Closes #600162 since it only updated the x86_64 hash so this aims to update the hashes for all platforms.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/600263
base-commit: d1d94eaa686bfdeb94b3935449f02322355efec7
