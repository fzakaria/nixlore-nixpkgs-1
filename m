From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] calibre-bin: adds binary release for `darwin`, `arch64-linux` and `x86_64-linux`
Date: Fri, 01 Nov 2024 12:14:20 +0000
Message-ID: <352851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352851
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on macOS seems to be [broken](https://github.com/NixOS/nixpkgs/blob/52a00c7e970a3a07237ac4c075ea74fb9cd01a06/pkgs/by-name/ca/calibre/package.nix#L233), so i made a binary package for it.

Since i didn't just want to commit a package soley for darwin, i've added linux as well.

Testing for both linux architectures would be highly appreciated as i currently don't run any nixos with GUI.

## Things done

- tested on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin (since it's a universal binary, i presume this works too)
  - [x] aarch64-darwin

I ran this against my existing calibre library and it started up nicely and loaded everything.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352851
base-commit: 70a60c9ed44318ce3b15e953d8220dfa655f3f30
