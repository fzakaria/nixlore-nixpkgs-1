From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] JetBrains IDEs updates 2024-06-25
Date: Tue, 25 Jun 2024 03:28:37 +0000
Message-ID: <322318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322318
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Includes the following updates:

    jetbrains.clion: 2024.1.3 -> 2024.1.4
    jetbrains.dataspell: 2024.1.2 -> 2024.1.3
    jetbrains.goland: 2024.1.3 -> 2024.1.4
    jetbrains.idea-community: 2024.1.3 -> 2024.1.4
    jetbrains.idea-ultimate: 2024.1.3 -> 2024.1.4
    jetbrains.phpstorm: 2024.1.3 -> 2024.1.4
    jetbrains.rider: 2024.1.3 -> 2024.1.4
    jetbrains.ruby-mine: 2024.1.3 -> 2024.1.4
    jetbrains.rust-rover: 2024.1.1 -> 2024.1.2
    jetbrains.webstorm: 2024.1.4 -> 2024.1.5

Release Notes:

* CLion: https://blog.jetbrains.com/clion/2024/06/2024-1-4-update-is-out/
* DataGrip: https://youtrack.jetbrains.com/articles/DBE-A-83165286/DataGrip-2024.1.3-241.17011.41-build-Release-Notes
* GoLand: https://youtrack.jetbrains.com/articles/GO-A-231735880
* IDEA Community & Ultimate: https://blog.jetbrains.com/idea/2024/06/intellij-idea-2024-1-4/
* PhpStorm: https://youtrack.jetbrains.com/articles/WI-A-231736133
* Rider: https://blog.jetbrains.com/dotnet/2024/06/24/resharper-rider-2024-1-4/
* RubyMine: https://youtrack.jetbrains.com/articles/RUBY-A-220365183
* WebStorm: https://youtrack.jetbrains.com/articles/WEB-A-233538508/WebStorm-2024.1.5-241.18034.50-build-Release-Notes

Tested:

* [ ] CLion
* [ ] DataGrip
* [ ] GoLand
* [x] IDEA Community / Ultimate (@ShadowRZ tested Community)
* [ ] PhpStorm
* [ ] Rider
* [ ] RubyMine
* [ ] RustRover
* [ ] WebStorm

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322318
base-commit: 5a4d916a63f6314c1b40fa8c1045d4bf21d19227
