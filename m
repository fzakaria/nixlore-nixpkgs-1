From: "lhanson" <lhanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] siril: 1.2.0 -> 1.2.1
Date: Mon, 06 May 2024 16:49:11 +0000
Message-ID: <309602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309602
X-GitHub-Login: lhanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Upgrade to latest upstream release: https://siril.org/download/2024-01-26-siril-1.2.1/

Add support for libcurl to enable features such as [photometric color calibration](https://siril.readthedocs.io/en/stable/processing/colors.html#photometric-color-calibration).

Remove exiv patch which has since been [merged](https://gitlab.com/free-astro/siril/-/commit/713b1d9c6edd9c7e0e00bd4ed05101cede6590bf) upstream.

## Things done

- Built on platform(s)
  - [x] x86_64-linux

- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309602
base-commit: e577daf8ba32782c5ef85b5635733902bbf85e53
