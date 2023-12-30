From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add palette-nvim and obsidian-nvim
Date: Sat, 30 Dec 2023 22:13:30 +0000
Message-ID: <277537.c1872616265@nixpkgs.nixlore.dev>
In-Reply-To: <277537@nixpkgs.nixlore.dev>
References: <277537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277537#issuecomment-1872616265
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the deprecation notice of veil.nvim worries me a bit, though not a big issue.

You are right, let's not add it. A nixvim user was asking for it, but I suggested that we wait for the stable rewrite.

>  Do you know if the script failure was transient or sthg else ?

My hypothesis is that it doesn't like the [message of the latest commit of nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/0e2d5bd4cbe75849a013901555d436a48c6680cb).
If this plugin gets a new commit, it might get rid of the error...
