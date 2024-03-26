From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tests.nixpkgs-check-by-name: Remove now that a separate repo is used
Date: Tue, 26 Mar 2024 20:41:13 +0000
Message-ID: <299301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299301
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Since https://github.com/NixOS/nixpkgs/pull/297901, the tool is fetched from https://github.com/NixOS/nixpkgs-check-by-name, so there's no need to keep it around in Nixpkgs anymore. This is the last step to addressing https://github.com/NixOS/nixpkgs/issues/286559.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Added a warning for the removed attribute
  - Not strictly necessary, since `tests.*` shouldn't be considered a stable API, but it doesn't hurt

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299301
base-commit: ab14a429cb1a6cc7b7b843a8ad2661ad1570e57c
