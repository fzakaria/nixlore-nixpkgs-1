From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsPackages: remove __attrsFailEvaluation
Date: Mon, 01 Jul 2024 18:44:22 +0000
Message-ID: <323868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323868
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds about 16,100 new packages for consideration by `nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names`.

The test (`nix-build pkgs/test/release/default.nix`) continues to pass.

These lines were added in https://github.com/NixOS/nixpkgs/pull/269356.

The new packages added are captured here: https://gist.github.com/philiptaron/268b3db85d0004bf929e3cf957678c8b

## Things done

- [x] Tested, as applicable:
  - [x] `nix-build pkgs/test/release/default.nix`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/323868
base-commit: 8f48c9241de143e8e60a826d405fa8dec5e49343
