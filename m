From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Mon, 24 Mar 2025 18:50:36 +0000
Message-ID: <392817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `config.services.bitbox-bridge` to NixOS.

Previous PR could be found here: https://github.com/NixOS/nixpkgs/pull/391415 

## Things done

- Adds the most basic service configuration for `config.services.bitbox-bridge`.
- Adds a nix test to check `bitbox-bridge` can be built & run.
- Adds `config.services.bitbox-bridge.runOnMount` to run the systemd service only on mount. It does proper systemd device unit registration when hardware wallet is plugged via udev.

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392817
base-commit: 8bc1b214c3173c53fa00f9ace2647cbffeefbdf3
