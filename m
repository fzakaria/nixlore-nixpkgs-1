From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] notion: 4.0.2 -> 4.0.3; fix build failure
Date: Wed, 23 Apr 2025 14:35:06 +0000
Message-ID: <401134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401134
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build errors in Notion (the tiling WM) by including missing headers
(`stdio.h`, `string.h`, `linux/limits.h`) and defining `_POSIX_C_SOURCE`. This
fixes issues with strdup, fdopen, and PATH_MAX when compiling under stricter C
standards, which we enforce.

I've also taken the liberty of updating the package to the latest tag, and adding myself to maintainers.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/401134
base-commit: ab6a20ddec5aeea1cf0de574d50868f89542ac80
