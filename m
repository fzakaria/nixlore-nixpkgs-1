From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 20:44:47 +0000
Message-ID: <400934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is frequent turmoil among reviewers as to how to best organise the commit history, most recently https://github.com/NixOS/nixpkgs/pull/398764.

This improves on that by clarifying the guidelines.

Relates to https://github.com/NixOS/nixpkgs/issues/387072

### The new guidelines
- Commits should be independent and understandable by themselves.
- Later commits that undo changes from earlier commits should be combined.
> [!Note]
> Reviewers should _not_ ask commit authors to make changes to the commit history unless it _clearly_ violates a written guideline.
> Notably there is a wide range of acceptable options for the commit history, ranging from many small independent commits to larger commits that are still independent and understandable by themselves.

---

This work is funded by [Antithesis](https://antithesis.com/) and [Tweag](https://tweag.io) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/400934
base-commit: 586d7410743d8e718fe8685b995d11b55631947d
