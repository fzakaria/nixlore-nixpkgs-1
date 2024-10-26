From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Workflow security fixes
Date: Sat, 26 Oct 2024 14:20:45 +0000
Message-ID: <351446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351446
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At NixCon we've had 13x1 and @basti564 report security problems with some Nixpkgs workflows, thank you! See the commit messages and contents for more details.

I explained these changes to @Mic92, so that he could immediately merge it.

We disabled the old compromised workflows, so that they wouldn't run anymore for all branches.

Ping @NixOS/security

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351446
base-commit: 900a2d40228fba7196ca552775eb8ce94f68340c
