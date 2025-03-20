From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitbox-bridge: add systemd service and udev rule for linux distributions
Date: Thu, 20 Mar 2025 00:37:46 +0000
Message-ID: <391415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391415
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Add udev rule to enable computer <> device communication.
- Add a systemd service.

In the next PR(not this one), I plan to create nixos module to introduce `programs.bitbox-bridge.enable` and `services.bitbox-bridge.enable` with few options. These changes in this PR I suspect is needed for all linux distributions other than `NixOS` that allows users to install `bitbox-bridge` via `nix` or `home-manager`.

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391415
base-commit: 035d482bbace52d032d6cc1588d3d08cc095d5aa
