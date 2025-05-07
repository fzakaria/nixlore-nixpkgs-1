From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libpq: 17.4 -> 17.5
Date: Wed, 07 May 2025 18:36:14 +0000
Message-ID: <405011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405011
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staging-part of #404572.

Release notes are not published, yet, but available through git:
https://github.com/postgres/postgres/blob/5e2f3df49d4298c6097789364a5a53be172f6e85/doc/src/sgml/release-17.sgml

There is one CVE:

> While unlikely, a SIGSEGV crash could occur if an incomplete multibyte character appeared at the end of memory. This was possible both in the server and in libpq-using applications. (CVE-2025-4207)

Does affect libpq, too, but doesn't seem critical.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] x86_64-linux pkgsStatic
  - [x] x86_64-linux pkgsMusl
  - [x] x86_64-linux pkgsCross.x86_64-freebsd
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405011
base-commit: 32fa0f61e2b621da2a332c65c94ab148276efa22
