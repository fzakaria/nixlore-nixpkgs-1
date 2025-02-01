From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/labeler-no-sync: fix backport labelling
Date: Sat, 01 Feb 2025 16:10:45 +0000
Message-ID: <378567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378567
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broken in https://github.com/NixOS/nixpkgs/pull/374921#issuecomment-2628927702 - and results in labelling every incoming PR.

Moving the OWNERS file away seems to be the only way to get the desired behavior. GitHub should only react to `CODEOWNERS`, so we should be safe by putting it into `.github/OWNERS`, right?

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378567
base-commit: 5229a43439e12bd46ae1ee6a22dc3e0286fdb3b4
