From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 01 Dec 2024 15:39:25 +0000
Message-ID: <352277.c2509823495@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2509823495
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run build for all vimPlugins again and nothing fails. Only `vimPlugins.coc-diagnostic` on `aarch64-darwin` and `vimPlugins.coc-diagnostic`, `vimPlugins.coc-css`, `vimPlugins.vim-agda` on `x86_64-darwin` (all of them also fail on master, probably darwin sandbox issue)
