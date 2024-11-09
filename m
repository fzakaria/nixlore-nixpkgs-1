From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.quarto-nvim: add dependencies
Date: Sat, 09 Nov 2024 09:59:15 +0000
Message-ID: <354634.c2466153628@nixpkgs.nixlore.dev>
In-Reply-To: <354634@nixpkgs.nixlore.dev>
References: <354634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354634#issuecomment-2466153628
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [It appears that](https://github.com/nix-community/nixvim/pull/2492#discussion_r1835151759) `otter-nvim` is actually needed for the well-functioning of this PR.
> 
> https://github.com/quarto-dev/quarto-nvim/blob/8e65ef463320545b16cff318d9bb717d003efe81/lua/quarto/runner/init.lua#L4
> 
> Otter is required for the code runner and is also mentioned that it will try to activate it https://github.com/quarto-dev/quarto-nvim?tab=readme-ov-file#language-support

Thanks for the details. Then it is quite in the grey zone of "requiredness". I would suggest to leave it in the dependencies.
