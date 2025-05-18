From: "SkrOYC" <SkrOYC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update info.json to Windsurf 1.9.0 Latest
Date: Sun, 18 May 2025 05:23:25 +0000
Message-ID: <408252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408252
X-GitHub-Login: SkrOYC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating from the official source

## https://windsurf-stable.codeium.com/api/update/darwin-arm64/stable/latest
```json
{
    "url": "https://windsurf-stable.codeiumdata.com/darwin-arm64/stable/fbebfca390b10f7a152fd231f94606109d576e12/Windsurf-darwin-arm64-1.9.0.zip",
    "name": "1.99.1",
    "version": "fbebfca390b10f7a152fd231f94606109d576e12",
    "productVersion": "1.99.1",
    "hash": "f9160a2d80f03776dba2ab43f4d863c3d2703ba2",
    "timestamp": 1747273203,
    "sha256hash": "44706f90321bdc4c2a2320a03c79fdd01c911236daa4cc675c597851974a268c",
    "supportsFastUpdate": true,
    "windsurfVersion": "1.9.0",
    "displayName": "macOS for Apple Silicon (.zip)"
}
```
## https://windsurf-stable.codeium.com/api/update/darwin-x64/stable/latest
```json
{
    "url": "https://windsurf-stable.codeiumdata.com/darwin-x64/stable/fbebfca390b10f7a152fd231f94606109d576e12/Windsurf-darwin-x64-1.9.0.zip",
    "name": "1.99.1",
    "version": "fbebfca390b10f7a152fd231f94606109d576e12",
    "productVersion": "1.99.1",
    "hash": "542b1e7c9a789d6e74ce074621e639f8664870eb",
    "timestamp": 1747273132,
    "sha256hash": "ae398d597cd143144c2bdc8bf0a853a1c57b6de2c86c95087a4be5db78252e75",
    "supportsFastUpdate": true,
    "windsurfVersion": "1.9.0",
    "displayName": "macOS for Intel (.zip)"
}
```
## https://windsurf-stable.codeium.com/api/update/linux-x64/stable/latest
```json
{
    "url": "https://windsurf-stable.codeiumdata.com/linux-x64/stable/fbebfca390b10f7a152fd231f94606109d576e12/Windsurf-linux-x64-1.9.0.tar.gz",
    "name": "1.99.1",
    "version": "fbebfca390b10f7a152fd231f94606109d576e12",
    "productVersion": "1.99.1",
    "hash": "1656587e5ee2ce29bcba02f2b2eac2fecc8ba7df",
    "timestamp": 1747272783,
    "sha256hash": "941640e3514a5ee524943135b439219243adb288fec484712ebc2935173aa938",
    "supportsFastUpdate": true,
    "windsurfVersion": "1.9.0",
    "displayName": "Linux x64 (.tar.gz)"
}
```
## Things done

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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/408252
base-commit: e06158e58f3adee28b139e9c2bcfcc41f8625b46
