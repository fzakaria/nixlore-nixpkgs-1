From: "daudi" <daudi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pdfstudio: added version 2024.0.0
Date: Mon, 06 May 2024 10:14:09 +0000
Message-ID: <309526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309526
X-GitHub-Login: daudi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also modified how it is called in all-packages.nix to pass the by-name check.

## Description of changes

Added new 2024 version. https://kbpdfstudio.qoppa.com/whats-new-in-pdf-studio-2024/

Also changed the way that the packages are called, to pass the by-name check. See the [README](https://github.com/NixOS/nixpkgs/blob/614d4b0abbcc78acc950fa8fbca375cb341834e4/pkgs/by-name/README.md#recommendation-for-new-packages-with-multiple-versions)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)



---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309526
base-commit: c26eaa26503b86ff48ab29c8cd4e4546255893d4
