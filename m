From: "DogeRam1500" <DogeRam1500@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] duplicacy-web init at 1.8.1
Date: Tue, 14 May 2024 00:39:54 +0000
Message-ID: <311512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311512
X-GitHub-Login: DogeRam1500
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Packaged duplicacy-web, a web-based frontend for the Duplicacy backup program. The homepage can be found at [1](https://duplicacy.com/) and release notes for 1.8.1 can be found at [2](https://forum.duplicacy.com/t/duplicacy-web-edition-1-8-1-releases/8419). It's also available as a dmg file for MacOS, but I haven't been able to figure out how to handle those.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [3](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- duplicacy-web

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/311512
base-commit: 333d5f902840650b63992711c3ab9757872b12c3
