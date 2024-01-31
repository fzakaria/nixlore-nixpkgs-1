From: "willbou1" <willbou1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] element-desktop-nightly: added package
Date: Wed, 31 Jan 2024 04:23:03 +0000
Message-ID: <285179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285179
X-GitHub-Login: willbou1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Element-desktop-nightly is the nightly version of element-desktop. For example, the nightly version enabled me to finally use my IME on Wayland and the new Rust implementation of the cryptographic algorithms.
https://element.io

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285179
base-commit: 632751bf0ceeefc74af7a9d2335ea923ad9c831a
