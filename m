From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The cause of reproducibility problem of bazel build in jaxlib
Date: Sun, 23 Jun 2024 07:19:12 +0000
Message-ID: <321920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321920
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A discussion issue for reproducibility issue with bazel that causes build failures in jaxlib package.

I created #296737 when I first noticed this problem. After it was fixed (by #291705), another person opened it again because the issue occurred again. As per https://github.com/NixOS/nixpkgs/pull/321559#pullrequestreview-2134078491, I am opening a new issue for discussing what are possible causes of this. Hopefully the original issue or a similar issue won't need to be opened again.

CC: @ndl @samuela @natsukium @GaetanLepage 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321920
