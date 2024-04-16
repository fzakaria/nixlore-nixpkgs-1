From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NixOS] Update zramSwap algorithm description
Date: Tue, 16 Apr 2024 21:09:10 +0000
Message-ID: <304638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304638
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/302973, it updates the options to `zramSwamp.algorithm`, but we haven't really updated the description since it's introduction in https://github.com/NixOS/nixpkgs/pull/52991 (6 years ago). Would probably be good to update the description to reflect the most current LTS kernel and recommendations.

Of note:
- lzo-rle, 842, and lz4hc algorithms have been added
- lzo-rle is now the default in the kernel

cc @zowoq @danbst 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304638
