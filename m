From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tests.haskell: prevent unnecessary rebuilds
Date: Mon, 17 Jun 2024 16:50:06 +0000
Message-ID: <320572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320572
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Prevent unnecessary rebuilds when Nix code is reformatted.

- #301014 

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [x] `nix-build -A tests.haskell.setBuildTarget`
  - [x] `nix-build -A tests.haskell.cabalSdist.localFromCabalSdist`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/320572
base-commit: e686fb141fe6baf34c864845fdda5f11b3d56b41
