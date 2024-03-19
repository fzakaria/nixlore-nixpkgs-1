From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: recurseIntoAttrs redefined several times
Date: Tue, 19 Mar 2024 22:35:30 +0000
Message-ID: <297278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297278
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[release-outpaths.nix](https://github.com/NixOS/nixpkgs/blob/fadc1d7ef25cba8580cc0380f07e686b1ad2fe49/pkgs/top-level/release-outpaths.nix#L61) and [rebuild-amount.sh](https://github.com/NixOS/nixpkgs/blob/fadc1d7ef25cba8580cc0380f07e686b1ad2fe49/maintainers/scripts/rebuild-amount.sh#L51) repeat the entire definition of this function instead of just referencing it.

additionally, it is aliased to `pkgs.recurseIntoAttrs`, `pkgs.lib.recurseIntoAttrs`, and `pkgs.lib.attrsets.recurseIntoAttrs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297278
