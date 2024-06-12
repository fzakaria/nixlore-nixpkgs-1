From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zsh-abbr: Install man page
Date: Wed, 12 Jun 2024 21:41:36 +0000
Message-ID: <319393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319393
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I wanted the read the man page :)

## Things done
- [x] Checked that `nix-shell -p zsh-abbr -I nixpkgs=$PWD --arg config '{allowUnfree = true;}' --run 'man abbr'` works

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/319393
base-commit: 45715e35e0f3dae1159dfe4137814603f7ae3ce8
