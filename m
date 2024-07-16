From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] treewide: make shell.nix files not use top-level `with` statement
Date: Tue, 16 Jul 2024 04:41:14 +0000
Message-ID: <327553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327553
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #208242
## Description of changes

This is a very boring PR.

- [x] Make all `shell.nix` instances that used a with at the top level not do that.

## Things done

- [x] Ran `nix-shell` in the following directories on `x86_64-linux`:
  - [x] `maintainers/scripts/convert-to-import-cargo-lock` (@winterqt)
  - [x] `pkgs/tools/security/metasploit` (@Mic92, @zowoq)
  - [x] `pkgs/development/tools/misc/travis` (@Mic92)
  - [x] `nixos/maintainers/scripts/azure-new` (@colemickens)
  - [x] `nixos/lib/test-driver` (@Mic92)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327553
base-commit: e3be8609968e2def7f0007fa23a75395b3af34b2
