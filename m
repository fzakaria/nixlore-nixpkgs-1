From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bloomeetunes: 2.10.15 -> 2.11.2
Date: Thu, 06 Mar 2025 14:43:49 +0000
Message-ID: <387613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387613
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes are to keep up to date with the latest features and fixes, changelog from 2.10.15 -> 2.11.2 below:

v2.11.2+167

Search History and autoPlay settings. 🕐
shuffling bug fix for playlist https://github.com/HemantKArya/BloomeeTunes/commit/664735da506c771fa5d175a2e3e2f8aa9bc129dc
add to queue bug fix https://github.com/HemantKArya/BloomeeTunes/commit/0be905c0c5c6e3e454f4557c7a0d8ce63ae1deca
autoPlay setting implt. in settings and upnext panel https://github.com/HemantKArya/BloomeeTunes/commit/974367f13198256e06d0e37ccb586d4ce8ff87ed
search suggestions with history https://github.com/HemantKArya/BloomeeTunes/commit/747a7fdf57547eff22f8fe0dadfc9273f1144e05

v2.11.1+165
Some Bug fixes. 🐛
ABI overrides disabled https://github.com/HemantKArya/BloomeeTunes/commit/8b0d589a2907c177d66228a33a039493c80b37a3
App updater & Version viewer fix for version greater than 1000+ https://github.com/HemantKArya/BloomeeTunes/commit/5c97fcf57aad2ee97cd25a404284afc56981fab6
Yt quality select fix https://github.com/HemantKArya/BloomeeTunes/commit/d8b6ddbe63b4d8ee2dd3e7ddc7bd4a2f459a347e

v2.11.0+164
Queue reordering, YT audio source, YT music faster loading and more 🎉
shifted to mediakit for windows https://github.com/HemantKArya/BloomeeTunes/commit/2b5d4bdb8782ca1da6616c94079805b2026b4e13
ytaudiosource implemented https://github.com/HemantKArya/BloomeeTunes/commit/6b5bba5fc0803a26f48ca2ed507f166dadb39c0f
mini player bug fixes https://github.com/HemantKArya/BloomeeTunes/commit/701c91a29d47b313060124cbe407a788b226737f
link processing removed https://github.com/HemantKArya/BloomeeTunes/commit/4a358b404d10b31dfce4faf93bf0e5dc3258f857
queue reordering and remove track from queue is now supported https://github.com/HemantKArya/BloomeeTunes/commit/608b73af54c48236cb20187f1b722e287374f075

v2.10.16+163
YT Link streams fix 🐛

v2.10.15+162
YT home explore fix 🐛

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/387613
base-commit: 58d2463f3bb79b044dd1d7222cffb9a962547133
