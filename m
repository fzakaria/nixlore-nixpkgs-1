From: "MrAwesome1996" <MrAwesome1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: lsb_release with name corrected
Date: Fri, 30 Aug 2024 00:43:06 +0000
Message-ID: <338287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338287
X-GitHub-Login: MrAwesome1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

There is an existing package for lsb_release but it is incorrectly named "lsb-release". Note the _dash_ (-) instead of an _underscore_ (_). This led me on a wild goose chase trying to figure out why, even though the package exists, I kept getting " error: undefined variable 'lsb_release' " on attempt to rebuild.

**Metadata**

Duplicate the contents of   [pkgs/os-specific/linux/lsb-release](https://github.com/NixOS/nixpkgs/tree/a0d6390cb3e82062a35d0288979c45756e481f60/pkgs/os-specific/linux/lsb-release)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338287
