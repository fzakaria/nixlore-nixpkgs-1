From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: fix unstable Gentoo patch URLs
Date: Tue, 26 Nov 2024 17:51:02 +0000
Message-ID: <359355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359355
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `?id=commitSha` these point to the main branch. One of the patches in this PR had in fact already disappeared! (I found the commit where it was added, so the URL works again)

I checked that all patches still resolve to the same contents.

## Things done

- Built on platform(s)
  - [x] x86_64-linux: 0 rebuilds... (it targets staging since one of these URLs was introduced in staging)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359355
base-commit: 1e91e272025737877e74bdc83c083b9a3db3552c
