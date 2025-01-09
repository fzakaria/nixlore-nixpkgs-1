From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/request-reviews: Fix code owner requests for filenames with spaces
Date: Thu, 09 Jan 2025 17:19:24 +0000
Message-ID: <372433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372433
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered in https://github.com/NixOS/nixpkgs/pull/368656#issuecomment-2564266513

Ping @SigmaSquadron 

## Things done
- [x] Tested `get-code-owners.sh` locally with a commit that changes a file with a filename that has a space

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/372433
base-commit: ce3899414dab3297cf025bfa356dc2da426feefd
