From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] [24.11]: Backport scheduled workflows
Date: Sat, 01 Feb 2025 10:46:53 +0000
Message-ID: <378508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378508
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Functionally, this is not required to be backported. But:
- it makes backporting PRs which touch those and other workflows at the same time easier.
- it hopefully prevents odd errors like those mentioned in https://github.com/NixOS/nixpkgs/pull/373935#issuecomment-2627045751
- it enables us to do #374921

## Things done

`git diff master -- .github/workflows ci` on this branch only returns diff for the OWNERS file now, nothing else anymore.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378508
base-commit: 7dc7652e20618fdcdee86404d0303b0b351af2ef
