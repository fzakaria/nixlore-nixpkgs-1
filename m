From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages.ezdxf: 1.3.2 -> 1.4.3, add updateScript, add withGui argument
Date: Fri, 28 Mar 2025 07:56:53 +0000
Message-ID: <393920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393920
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mozman/ezdxf/blob/refs/tags/v1.4.3/notes/pages/CHANGELOG.md
https://github.com/mozman/ezdxf/compare/refs/tags/v1.3.2...refs/tags/v1.4.3

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `493f6d1f1c47bb17af70cc78205fb950f00c07e6`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- meerk40t
- meerk40t.dist
- python312Packages.ezdxf
- python312Packages.ezdxf.dist
- python313Packages.ezdxf
- python313Packages.ezdxf.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- meerk40t
- meerk40t.dist
- python312Packages.ezdxf
- python312Packages.ezdxf.dist
- python313Packages.ezdxf
- python313Packages.ezdxf.dist

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- meerk40t
- meerk40t.dist
- python312Packages.ezdxf
- python312Packages.ezdxf.dist
- python313Packages.ezdxf
- python313Packages.ezdxf.dist

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- meerk40t
- meerk40t.dist
- python312Packages.ezdxf
- python312Packages.ezdxf.dist
- python313Packages.ezdxf
- python313Packages.ezdxf.dist

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/393920
base-commit: 239d009d1d5b1697cb23ba220202398a9102d1d2
