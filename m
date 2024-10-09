From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve guidelines on commit separation
Date: Wed, 09 Oct 2024 19:55:39 +0000
Message-ID: <347586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347586
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/346858 we identified the need for clearer commit guidelines on the degree of commit separation for PRs. Let's use this issue to discuss it.

Currently we have these two pieces in [our commit conventions](https://github.com/NixOS/nixpkgs/blob/5c44d7c8bea4b6c38f6d29c3871f7f144a6cb558/CONTRIBUTING.md#commit-conventions):

> Create a commit for each logical unit.

> If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.

Ping @GetPsyched @fpletz @vifino

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347586
