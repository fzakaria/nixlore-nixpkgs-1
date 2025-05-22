From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/eval: don't evaluate packages marked as broken
Date: Thu, 22 May 2025 19:41:41 +0000
Message-ID: <409867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409867
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took this out of #406825, which we realized needs more work. Still, the change to evaluation of broken packages is good to fix cases like https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2878873137.

Since the first two commits of that PR kind of belong together for me, I squashed them. I also adjusted the commit message slightly, so that it doesn't refer to the "next commit" anymore, which would be the release-checks. Instead the reasoning is now more along the lines of fixing the above mentioned issue without causing regressions for unfree packages.

## Things done

- [x] Let's look at the eval results / "rebuilds" this produces.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/409867
base-commit: 20752397049c5a619960ec90feb4e35fa9887fc1
