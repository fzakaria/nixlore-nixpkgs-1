From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] postgresql.pg_config: add check to confirm output is correct
Date: Sun, 23 Mar 2025 15:36:02 +0000
Message-ID: <392418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392418
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a test for the new `pg_config` introduced in #388807, as discussed in
https://github.com/NixOS/nixpkgs/pull/388807#discussion_r2008805812.

## Things done

Building this PR on current staging is only possible when temporarily applying the changes in #392267.

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
  - [x] pkgsStatic (x86_64-linux)
  - [x] withJIT (x86_64-linux)
  - [x] FreeBSD cross
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392418
base-commit: f0313503cd15f9dd99ed0007e3daa4db1f4adddd
