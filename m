From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.weasyprint: 64.1 -> 65.0
Date: Mon, 24 Mar 2025 17:23:55 +0000
Message-ID: <392788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392788
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating weasyprint to 65.0. Changelog: https://github.com/Kozea/WeasyPrint/releases/tag/v65.0

Needs an update to `python3Packages.cssselect2` as well, so included. Changelog: https://github.com/Kozea/cssselect2/releases/tag/0.8.0

Also adopt weasyprint and "modernize" the package (although most of that is sorting stuff nicely).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of direct reverse dependencies.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392788
base-commit: ff58e3da68bfd45acd71f30a96d90e1e2be8c9d2
