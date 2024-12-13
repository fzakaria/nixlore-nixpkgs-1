From: "NewDawn0" <NewDawn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] Add newdawn pkgs
Date: Fri, 13 Dec 2024 17:37:29 +0000
Message-ID: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary of Changes
Hi everyone. Over the years I've created some packages which could be useful, some of which are already in use by some of my colleagues. So I thought I'd distribute the popuplar packages.

This pull request adds the following new packages to nixpkgs:

- [ansi-cheatsheet](https://github.com/NewDawn0/ansi/): A blazingly fast cheatsheet for ANSI escape codes.
- [asciiWeather](https://github.com/NewDawn0/asciiWeather/): A CLI screensaver showing weather states, inspired by [ascii-rain](https://github.com/nkleemann/ascii-rain/).
- [up](https://github.com/NewDawn0/up/): A fast utility to navigate up relative directories.
- [Note:](https://github.com/NewDawn0/note/) A tool to take temporary notes, automatically removed when the editor exits.
- [vocab](https://github.com/NewDawn0/vocab/): A CLI tool to practice vocabulary, featuring auto-correct and auto-translation.
- [Notify](https://github.com/NewDawn0/notify/): A cross-platform CLI tool to send notifications.
- [dirstack](https://github.com/NewDawn0/dirStack/): Quickly switch between directories using a quicklist.
- [Ex](https://github.com/NewDawn0/ex/): A wrapper for extracting common archive formats.
- [Gen](https://github.com/NewDawn0/gen/): An extensible project generator.
- [Nixie-clock](https://github.com/NewDawn0/nixieClock/): A terminal clock displayed in [nixie tube](https://en.wikipedia.org/wiki/Nixie_tube) style.
- [Shredder](https://github.com/NewDawn0/shredder/): Securely delete files.
- [Translate](https://github.com/NewDawn0/tl/): Translate text directly from the CLI.

These tools are lightweight, efficient, and designed to improve productivity in the terminal.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html)
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/364975
base-commit: e028379cfb9d92e49120e46045042998dfed87d0
