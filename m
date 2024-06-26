From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Direnv support
Date: Wed, 26 Jun 2024 14:21:38 +0000
Message-ID: <322650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322650
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Split off from https://github.com/NixOS/nixpkgs/pull/322512, since there's a bunch of discussion just about direnv.

This creates a `.envrc`, so that if you have https://direnv.net/ installed, the `shell.nix` is loaded automatically.

Ping @Frontear @mweinelt @peterhoeg 

## Things done
- [x] Tested https://direnv.net/ integration

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322650
base-commit: 81a775210cbafd7acb66035740437e95b8f03f46
