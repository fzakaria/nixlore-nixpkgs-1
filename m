From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: squeekboard (with cross compilation)
Date: Fri, 04 Oct 2024 13:47:36 +0000
Message-ID: <346432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346432
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsCross.armv7l-hf-multiplatform.squeekboard`
2. see an error

### Build log

https://gist.github.com/chayleaf/f4e679a225130c3241ccedca6576235a

### Additional context

Not building squeekboard-test-layout when cross compiling may be enough?

### Notify maintainers

@Artturin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346432
