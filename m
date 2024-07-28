From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: neovim-gtk-unwrapped for `config.programs.neovim.package`
Date: Sun, 28 Jul 2024 09:44:44 +0000
Message-ID: <330607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330607
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now it's not obvious how to enable neovim with the GTK variant of the package. Setting  `config.programs.neovim.package = pkgs.neovim-gtk;` results in "error: attribute 'lua' missing". Presumably an unwrapped package is necessary.

**Project description**

Same as neovim-gtk, but usable in `config.programs.neovim.package`.

**Metadata**

N/A, same as neovim-gtk.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330607
