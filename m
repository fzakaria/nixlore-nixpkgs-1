From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: llvmPackages_git.libc
Date: Sun, 17 Mar 2024 06:59:21 +0000
Message-ID: <296577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296577
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I would love to see LLVM libc packaged in nix. Since it is still in development I think it should placed in llvmPackages_git for LLVM 19. See #296284 for llvmPackages_git.

At the moment, llvm's libc only supports static linking and may or may not work with libc++.  I expect this to change in the future.

Packaging llvm libc would make testing llvm libc a lot easier with the ability to override the llvm gitRelease.

**Metadata**

* homepage URL: https://github.com/llvm/llvm-project
* source URL: https://github.com/llvm/llvm-project/tree/main/libc
* license: apache 2 with llvm exceptions
* platforms: unix, linux, darwin (and windows?)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296577
