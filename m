From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] luaPackages: update on 2025-04-11
Date: Fri, 11 Apr 2025 15:04:47 +0000
Message-ID: <397956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397956
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
Haven't had a chance to look into the package upstream. But, we have a handful of errors that have been consistent lately.
```bash
ERROR: The following plugins failed to update:
ERROR: bit32: Command '['luarocks', 'nix', '--maintainers=lblasc', 'bit32', '5.3.0-1', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: digestif: Command '['luarocks', 'nix', 'digestif', '--lua-version=5.3']' returned non-zero exit status 1.
ERROR: gitsigns.nvim: Command '['luarocks', 'nix', 'https://raw.githubusercontent.com/lewis6991/gitsigns.nvim/main/gitsigns.nvim-scm-1.rockspec', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: ljsyscall: Command '['luarocks', 'nix', '--maintainers=lblasc', 'ljsyscall', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: lmathx: Command '['luarocks', 'nix', '--maintainers=alexshpilkin', 'lmathx', '--lua-version=5.3']' returned non-zero exit status 1.
ERROR: lmpfrlib: Command '['luarocks', 'nix', '--maintainers=alexshpilkin', 'lmpfrlib', '--lua-version=5.3']' returned non-zero exit status 1.
ERROR: lpeg: Command '['luarocks', 'nix', '--maintainers=vyp', 'lpeg']' returned non-zero exit status 99.
ERROR: lua-subprocess: Command '['luarocks', 'nix', '--maintainers=scoder12', 'https://raw.githubusercontent.com/0x0ade/lua-subprocess/master/subprocess-scm-1.rockspec', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: luaossl: Command '['luarocks', 'nix', 'luaossl', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: magick: Command '['luarocks', 'nix', '--maintainers=donovanglover', 'magick', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: plenary.nvim: Command '['luarocks', 'nix', 'https://raw.githubusercontent.com/nvim-lua/plenary.nvim/master/plenary.nvim-scm-1.rockspec', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: rest.nvim: Command '['luarocks', 'nix', '--maintainers=teto', 'rest.nvim', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: telescope.nvim: Command '['luarocks', 'nix', 'telescope.nvim', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: toml-edit: Command '['luarocks', 'nix', '--maintainers=mrcjkb', 'toml-edit', '--lua-version=5.1']' returned non-zero exit status 1.
ERROR: tree-sitter-norg: Command '['luarocks', 'nix', '--maintainers=mrcjkb', 'tree-sitter-norg', '--lua-version=5.1']' returned non-zero exit status 1.
```
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/397956
base-commit: 1ea0ae937810b0227ebe1249000c3d5d3043bd22
