From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixfmt-rfc-style: 2024-08-16 -> 2024-11-26
Date: Thu, 28 Nov 2024 17:43:05 +0000
Message-ID: <359904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359904
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most importantly, https://github.com/NixOS/nixfmt/pull/233 and https://github.com/NixOS/nixfmt/pull/257 fix the poor formatting of `mkRenamedOptionModule` code, and was the last blocker before we can move on with https://github.com/NixOS/nixpkgs/pull/322537!

Other changes:
- https://github.com/NixOS/nixfmt/pull/240 deprecates passing directories as CLI args, instead using [treefmt](https://github.com/numtide/treefmt) is recommended.
- https://github.com/NixOS/nixfmt/pull/246 fixes some problems with floats.
- https://github.com/NixOS/nixfmt/pull/247 fixes trailing spaces not always being stripped.
- https://github.com/NixOS/nixfmt/pull/248 ensures that the ownership of files isn't changed when formatting them.
- https://github.com/NixOS/nixfmt/pull/249 fixes some poor formatting of some attribute selections.
- https://github.com/NixOS/nixfmt/pull/262 ensures that 64-bit integers don't get trimmed on 32-bit platforms.
- https://github.com/NixOS/nixfmt/pull/264 adds a `--filename` flag to allow setting the filename in error messages when formatting standard input.
- https://github.com/NixOS/nixfmt/pull/243 added [installation and integration docs](https://github.com/NixOS/nixfmt?tab=readme-ov-file#installation-and-usage-instructions).
- https://github.com/NixOS/nixfmt/pull/238 created a [`.pre-commit-hooks.yaml`](https://github.com/NixOS/nixfmt/blob/master/.pre-commit-hooks.yaml) for integration with [pre-commit](https://pre-commit.com/)

(maybe we should start making proper releases..)

Ping @NixOS/nix-formatting for review and approval

## Things done
- [x] Built and tested on `x86_64-linux`

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359904
base-commit: c7c136a6105863cb34d2f26ae936331467c3cb3c
