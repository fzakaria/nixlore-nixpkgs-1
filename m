From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: `pkgs.tree-sitter-grammars.tree-sitter-gitcommit`
Date: Fri, 26 Jul 2024 19:04:20 +0000
Message-ID: <330242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330242
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> A tree-sitter grammar for gitcommit messages

**Metadata**

* homepage URL: https://github.com/gbprod/tree-sitter-gitcommit
* source URL: https://github.com/gbprod/tree-sitter-gitcommit
* license: wtfpl
* platforms: don't know, and looks like other tree sitter grammars don't list platforms either

**Note**

Looks like it is being generated for nvim here  https://github.com/NixOS/nixpkgs/blob/117e019c5d9864ecf34d6b5bcf12a0362ca896df/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix#L813 .

I don't know if that works properly; I don't use nvim. I'm guessing it very likely does, and, if so, resolving this issue should be (almost) entirely a light refactoring job of massaging it into https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/development/tools/parsing/tree-sitter/grammars.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330242
