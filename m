From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patool: Missing shell completion
Date: Tue, 13 Aug 2024 19:12:23 +0000
Message-ID: <334457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334457
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Apparently, bash-completion for `patool` is not available since version 1.15 (2.0.0 for nixpkgs).

### Steps To Reproduce

1. `nix-shell -p patool`
2. `patool` `tab` `tab`

### Expected behavior

`patool`'s sub-commands completion should appear. File completion shown instead.

### Additional context

Discussions in the original `patool` repository:

- wummel/patool#41
- wummel/patool#127

Also, completion from `bash-completion` package was removed:

- scop/bash-completion#506

Here's how bash-completion generates in AUR-package:

- https://aur.archlinux.org/cgit/aur.git/commit/?h=patool&id=9eee632dca6073d4badc7e8a9557c03495fac7e1

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334457
