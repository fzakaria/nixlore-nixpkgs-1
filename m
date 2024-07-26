From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] live-server: init at 0.7.0
Date: Fri, 26 Jul 2024 21:49:00 +0000
Message-ID: <330279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330279
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://github.com/lomirus/live-server. It's a simple live server.

This is the "Rust alternative to live-server" referred to in [`pkgs/tools/nix/web-devmode.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/nix/web-devmode.nix#L74).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330279
base-commit: 6a037089e1d7f14ac4b1d0f560a45d01b7fd0f8e
