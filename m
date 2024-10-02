From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vento Treesitter grammar crashes Neovim
Date: Wed, 02 Oct 2024 22:40:54 +0000
Message-ID: <345923.c2389807446@nixpkgs.nixlore.dev>
In-Reply-To: <345923@nixpkgs.nixlore.dev>
References: <345923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345923#issuecomment-2389807446
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nowhere near information.what neovim/ what nixpkgs ? Does it crash with regex-based syntax or the grammar you install ? how ?  

> This is also not reproducible when installing the grammar through nvim-treesitter 

You can install those via nix too `pkgs.vimPlugins.nvim-treesitter-parsers.nix` for instance. They might get outdated in which case you can run the updater. Depends if you run neovim unstable or stable too. My personal take is that for this kind of trouble you are on your own. treesitter + neovim is not robust.
