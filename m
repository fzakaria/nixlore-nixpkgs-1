From: "tylerstyle" <tylerstyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wyrmrss: init at 0.43.1
Date: Wed, 09 Dec 2026 19:30:56 +0000
Message-ID: <599991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599991
X-GitHub-Login: tylerstyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209193056.ges8TOyZSRfKM-yGJD0BHLcCYjIQ5iOo2KQZsAuzCt0@z>

Wyrm is a free, self-hosted RSS and Atom reader for web and mobile, also available as a desktop app. A server can host several accounts, each with its own feeds and settings.
Project at https://github.com/wyrmrss/WyrmRSS and https://wyrmrss.com

The scope of this PR is the wyrm-server and web frontend, not the desktop app.
The dev, @kryoseu (see wyrmrss/WyrmRSS#476), will be co-maintainer of this package.

My testing was done on a nixOS Server and multiple clients and the draft for package.nix, the derivation and testing was done with the help of AI, as stated in the commits.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599991
base-commit: e592d51875b217441b19edbb4a91b15af72e8fd8
