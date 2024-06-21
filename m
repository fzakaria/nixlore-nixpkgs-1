From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron update script broken
Date: Fri, 21 Jun 2024 12:14:20 +0000
Message-ID: <321490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321490
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The electron [`update.py`](https://github.com/NixOS/nixpkgs/blob/892cdcec93565f63c8419acc834f83c6b6dac4c9/pkgs/development/tools/electron/update.py#L2) script depends on `nix-universal-prefetch`, which was removed by 578d7e717848de3259baa52262a9267a9cdf6277 in #321436.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `cd pkgs/development/tools/electron/update.py; ./update.py update-all`

### Expected behavior
The update scripts succeeds.

### Notify maintainers
(myself)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321490
