From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] emacs: add panchoh as maintainer
Date: Wed, 26 Mar 2025 20:56:56 +0000
Message-ID: <393504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393504
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I humbly request to join the Emacs brotherhood here, and help maintain the Emacs module in nixpkgs.

I’m aware that [I still have much to learn](https://github.com/NixOS/nixpkgs/pull/386173), but I’ve also managed to get [a](https://github.com/NixOS/nixpkgs/pull/238737) [couple](https://github.com/NixOS/nixpkgs/pull/367148) [of](https://github.com/NixOS/nixpkgs/pull/383623) [bumps](https://github.com/NixOS/nixpkgs/pull/384575) right.

By becoming a maintainer here, I reckon that I’ll get notified whenever PRs are opened that affect the Emacs module, and that will help me become more proficient in it (instead of having to hunt for those PRs when I remember to).

I also plan to become a maintainer of the Emacs module on [stylix](https://github.com/danth/stylix/issues/1020#issuecomment-2737578575).

As background, my first contribution to nixpkgs was a simple fix for [caddy](https://github.com/NixOS/nixpkgs/pull/97988), back in 2020, and since then I've fallen in love __hard__ with nix, and NixOS has been my daily driver for my humble fleet of boxen for two years now (I’m actually somewhat proud if my [flake](https://github.com/panchoh/nixos)).

I also help maintain [autofirma-nix](https://github.com/nix-community/autofirma-nix), which was recently accepted into the nix-community org, yay!

I used to maintain [a build](https://aur.archlinux.org/cgit/aur.git/log/?h=emacs28-git) of Emacs 28 on Arch Linux’ AUR, back when native compilation was all the rage.

I’d appreciate any feedback you have to give me, especially if this approach is not appropriate.

Thanks for your time and attention, and may the winter snows be gentle upon your roof.

CC @jian-lin

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/393504
base-commit: b25091c0503808489a49b6e76d38986b77fb7265
