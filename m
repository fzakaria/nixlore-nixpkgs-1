From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nix: Fix example for `nix.settings` option
Date: Tue, 19 Mar 2024 18:16:07 +0000
Message-ID: <297241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297241
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Attribute sets aren't valid option values, needs to be a list.
In the future we could also adjust the module to accept attribute sets as well, but for now let's just have a correct example.

This was discovered [in Nix Hour 66](https://www.youtube.com/live/BX4rUwglszo?feature=shared&t=1774) :)

## Things done

- Built the NixOS manual successfully and checked that it looks correct
- Verified that the example works

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/297241
base-commit: f4fb648799ae71ac118a2a1c8b92698f2a01e246
