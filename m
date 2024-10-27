From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.magma-nvim-goose: migrate to magma-nvim
Date: Sun, 27 Oct 2024 16:46:02 +0000
Message-ID: <351703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351703
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [`vimPlugins.magma-nvim-goose`](https://github.com/NixOS/nixpkgs/commit/85c1280f0e3c5ff1cb6a47e051b4481e22c1f67d) package should be deprecated in favor of a new `vimPlugins.magma-nvim` package, as its current `src` (https://github.com/WhiteBlackGoose/magma-nvim-goose) was [archived on 2023/07/03](https://github.com/WhiteBlackGoose/magma-nvim-goose/commit/9a626aab63361d027541d023707f82e28d7f872c) in favor of its [upstream repository](https://github.com/dccsillag/magma-nvim).

This deprecation also affects the [`programs.nixvim.plugings.magma-nvim` NixVim plugin](https://github.com/nix-community/nixvim/blob/bb0e3892a27efdc6f9c1771927f513577cb1c671/plugins/by-name/magma-nvim/default.nix).

---

Cc: @GaetanLepage

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351703
