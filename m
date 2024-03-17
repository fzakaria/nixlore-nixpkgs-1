From: "LongerHV" <LongerHV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kubernetes-polaris: 8.5.5 -> 9.3.0
Date: Sun, 17 Mar 2024 08:20:08 +0000
Message-ID: <296588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296588
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates kubernetes-polaris to 9.3.0.
This release includes migration from packr to go:embed, so we can remove this dependency.

pbsds edit: closes https://github.com/NixOS/nixpkgs/pull/340925

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/296588
base-commit: e5d8f7365241d85b8a4cc124fb198463b3a49019
