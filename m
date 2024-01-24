From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox only does half of a pgo
Date: Wed, 24 Jan 2024 19:02:00 +0000
Message-ID: <283563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283563
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Please see the build logs of librewolf here: https://cache.nixos.org/log/zp0yl7wbny3kdw3d9fmgxibcvk1n5y9k-librewolf-unwrapped-121.0.1-1.drv

You can find `--enable-profile-generate=cross` for the first build. The second build should have `--enable-profile-use=cross` set, but it's not there.

### Notify maintainers

@lovesegfault @mweinelt @squalus

### Additional context

I also think the current way of doing PGO can be improved. I am working on splitting the derivation into two, one for profile generation and one for profile use, which should also make investigating this problem easier.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283563
