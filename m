From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/services.bees: fix eval
Date: Sun, 01 Sep 2024 20:41:36 +0000
Message-ID: <338888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338888
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- removal of "with lib;" left in a naked use of `mod`, so prefixed it with `lib.`
- on-save hook put the whole file through `nixfmt`, let's see what the CI machinery thinks about that...

## Things done

- Built on platform(s)
  - [v ] x86_64-linux

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/338888
base-commit: c1e0777a2263c776a212c86d984eb0b2b2486a2a
