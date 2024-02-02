From: "fabiandrinksmilk" <fabiandrinksmilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch base16-schemes to new schemes repo
Date: Fri, 02 Feb 2024 00:12:14 +0000
Message-ID: <285671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285671
X-GitHub-Login: fabiandrinksmilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `base16-schemes` package uses the [tinted-theming/base16-schemes](https://github.com/tinted-theming/base16-schemes) repository, which has now been archived by the owner in favor of [tinted-theming/schemes](https://github.com/tinted-theming/schemes)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Search for the base16-schemes package on search.nixos.org
2. Either click on the homepage link or find the repo from the source
3. Find out that it's archived

### Expected behavior
The package should use the new repo to include more schemes that aren't available in the old repo.

### Screenshots
The README of the old repo:
![image](https://github.com/NixOS/nixpkgs/assets/52062042/f430276a-8aa8-4893-b0d4-0b1bbd9bc899)

### Notify maintainers
@DamienCassou

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285671
