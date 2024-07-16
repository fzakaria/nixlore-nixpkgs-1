From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/amazon-image: remove top-level `with lib`
Date: Tue, 16 Jul 2024 05:05:28 +0000
Message-ID: <327559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327559
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #208242 

## Description of changes

Removed top-level `with lib` and replaced with equivalent code. Pretty boring.

## Things done

- [x] `nix-build nixos/release.nix -A manual.x86_64-linux` (which evaluates these files)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327559
base-commit: 690ebc7acf38aebf428ec3327e48543058e33c5d
