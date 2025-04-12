From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows: make requested permissions explicit for create-github-app-token
Date: Sat, 12 Apr 2025 17:13:45 +0000
Message-ID: <398180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398180
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #396875

This is essentially only best-practice, because each token that is created already uses a separate GitHub App with specifically scoped privileges only.

Still, being even more explicit here is not wrong, I think.

## Things done

Not tested manually, because I don't have a repo with all those apps set up. The action input names are taken from https://github.com/actions/create-github-app-token/blob/main/action.yml - and which privileges we are using is already described in comments.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398180
base-commit: 98e45db76da9492efa4c66d24ec43894085789bb
