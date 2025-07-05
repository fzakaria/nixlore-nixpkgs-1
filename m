From: "balor" <balor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] walker: 0.12.23 -> 0.12.28
Date: Sat, 05 Jul 2025 23:29:52 +0000
Message-ID: <422813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422813
X-GitHub-Login: balor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Updates walker to version 0.12.28.

## Changes
- Updated version from 0.12.23 to 0.12.28
- Added `libqalculate` as build dep

## Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

## Testing
- [x] Package builds successfully with `nix-build -A walker`
- [x] Application runs and displays correct version
- [x] No build warnings or errors

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422813
base-commit: 598820e0ddc19ff2d93ab73185d6a65520fcb470
