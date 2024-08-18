From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bun.fetchDeps & bun.ConfigHook
Date: Sun, 18 Aug 2024 07:39:58 +0000
Message-ID: <335534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335534
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds hooks to fetchDeps & configHook for bun like the other ones that have been implemented.
This would be usefull as you could have packages from bun that work in nixpkgs.

### An example of how this can be used:
I have one that is a Tauri app that would work well with hooks that @getchoo implemented (which is looking to submit) to build Tauri applications.

CC maintainers: @cdmistman, @thilobillerbeck, @06kellyjac, @DAlperin 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335534
