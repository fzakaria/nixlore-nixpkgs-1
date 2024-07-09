From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pyqt5: 5.15.9 -> 5.15.10
Date: Tue, 09 Jul 2024 16:30:55 +0000
Message-ID: <325893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325893
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release announcement mentions that Python 3.12 is now supported:
https://www.riverbankcomputing.com/pipermail/pyqt/2023-October/045542.html

Without this update I'm seeing a segfault when trying to import PyQt5 on Python 3.12.

Resolves #325804, resolves #326048, resolves #325946

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  - "3726 packages updated". I'll let OfBorg chew through these...
- [x] Tested basic functionality: tested and built the `git-cola` GUI while submitting this PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/325893
base-commit: 149c046f4d6772bf6148ceaa30659d3d67986158
