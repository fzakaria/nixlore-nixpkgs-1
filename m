From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.specs-nvim does not work in Neovim 0.10
Date: Fri, 28 Jun 2024 14:24:28 +0000
Message-ID: <323168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323168
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Specs-nvim does not work in Neovim 0.10 and the author has not updated the upstream version.
The derivation should point to the updated fork instead: https://github.com/cxwx/specs.nvim/tree/main

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use specs-nvim with Neovim 0.10
2. Trigger specs-nvim
3. It errors
4. https://github.com/edluffy/specs.nvim/issues/31

### Additional context

Should I have used the out-of-date packaging report issue template instead?

### Notify maintainers

@teto

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323168
