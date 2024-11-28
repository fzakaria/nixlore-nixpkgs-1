From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Thu, 28 Nov 2024 17:05:18 +0000
Message-ID: <359898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `lib.filesystem.packagesFromDirectoryRecursive`:
- provide a more-precise type signature than `AttrSet -> AttrSet` ;
- explain what the `callPackage` parameter is, provide a more-precise type signature for it as part of the function's ;
- remove boilerplate from the “Inputs” section to improve readability ;
- explain each example ;
- warn of the function's limitation with scopes, *i.e.* that it is unable to make nested scopes for sub-directories.


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested building the nixpkgs manual (`nix-build doc/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359898
base-commit: c37067f877b2d9ef9a6248db5b1914adbfbcc902
