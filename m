From: "stfnx" <stfnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EOL package DigitalBitBox -> Replace with BitBox App
Date: Sat, 11 Nov 2023 12:16:57 +0000
Message-ID: <266846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266846
X-GitHub-Login: stfnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShiftCrypto stopped selling the [BitBox01/DigitalBitBox](https://bitbox.swiss/bitbox01/) in 2019, announced the products EOL and [now strongly suggests to stop using it](https://bitbox.swiss/blog/the-end-of-the-road-for-the-bitbox01/) and transition to a more secure solution like the successor [BitBox02](https://bitbox.swiss/bitbox02/).

The package [digitalbitbox](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/misc/digitalbitbox/default.nix) is the companion app of this EOL product and points to an [archived repo](https://github.com/digitalbitbox/dbb-app) last updated in 2020.

There are also some related options:
[`hardware.digitalbitbox`](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/hardware/digitalbitbox.nix) and `hardware.digitalbitbox.package`
[`programs.digitalbitbox`](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/programs/digitalbitbox/default.nix) and `programs.digitalbitbox.package`

The package and options should be replaced with the new [bitbox-wallet-app](https://github.com/digitalbitbox/bitbox-wallet-app).

Maintainers: @vidbina @freezeboy 
BitBox team: @douglasbakkum @jonasschnelli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266846
