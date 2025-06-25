From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keymap-drawer: init at 0.22.0
Date: Wed, 25 Jun 2025 23:10:51 +0000
Message-ID: <420068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420068
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<h1 align="center">https://caksoylar.github.io/keymap-drawer/logo.svg</h1>

Add the [keymap-drawer](https://github.com/caksoylar/keymap-drawer) python package, which I've been using to draw [my glove80 keymap](https://github.com/MattSturgeon/Glove80-Config) via an [out-of-tree package](https://github.com/MattSturgeon/glove80-config/blob/d55267dd26593037256b35a5d6ebba0f75541da5/packages/keymap-drawer.nix). This PR upstreams that package to nixpkgs.

keymap-drawer is able to render [ZMK](https://zmk.dev) and [QMK](https://qmk.fm) keymaps to SVG images.

The upstream repo currently has _nearly_ 1000 GitHub Stars. It can be used as a python module, although it is primarily intended to be used as a CLI tool.

As an alternative to using the package directly, upstream also provides a GitHub Actions "reusable workflow" and a web-app.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Used this branch as a flake input to my glove80 keymap, and used this package instead of the out-of-tree package. Everything seems to work as expected.
- [ ] [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420068
base-commit: df6ad2118bd2d7855a42c11bdf02e84f96924715
