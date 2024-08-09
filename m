From: "ineiti" <ineiti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: proctools
Date: Fri, 09 Aug 2024 09:25:24 +0000
Message-ID: <333403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333403
X-GitHub-Login: ineiti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Implements the `pfind`, `pgrep`, and `pkill` for Darwin and OpenBSD.

**Metadata**

* homepage URL: https://proctools.sourceforge.net
* source URL: https://downloads.sourceforge.net/project/proctools/proctools/0.4pre1/proctools-0.4pre1.tar.gz
* license: "BSD-3-Clause", "BSD-4-Clause-UC"
* platforms: OpenBSD, darwin

**Patches**

It doesn't build as-is on my mac, here are some patch files from the brew-project:

https://raw.githubusercontent.com/Homebrew/formula-patches/f411d167/proctools/patch-pfind-Makefile.diff
https://raw.githubusercontent.com/Homebrew/formula-patches/f411d167/proctools/patch-pfind-pfind.c.diff
https://raw.githubusercontent.com/Homebrew/formula-patches/f411d167/proctools/patch-pgrep-Makefile.diff
https://raw.githubusercontent.com/Homebrew/formula-patches/f411d167/proctools/patch-pkill-Makefile.diff
https://raw.githubusercontent.com/Homebrew/formula-patches/f411d167/proctools/patch-proctools-fmt.c.diff
https://raw.githubusercontent.com/Homebrew/formula-patches/f411d167/proctools/patch-proctools-proctools.c.diff
https://raw.githubusercontent.com/Homebrew/formula-patches/f411d167/proctools/patch-proctools-proctools.h.diff

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333403
