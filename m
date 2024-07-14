From: "cavearr" <cavearr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Support OSX ARM64 for Nwjs
Date: Sun, 14 Jul 2024 19:32:11 +0000
Message-ID: <327191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327191
X-GitHub-Login: cavearr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Minimal modifications to support NWJs package for OSX with ARM cpu

Changelog:
========

pkgs/development/tools/nwjs/default.nix

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327191
base-commit: 6b8b905467545585effe9683877bdb0818b45c54
