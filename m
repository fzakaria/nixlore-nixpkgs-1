From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.otter-nvim: add dependencies
Date: Fri, 28 Jun 2024 15:38:15 +0000
Message-ID: <323107.c2197195894@nixpkgs.nixlore.dev>
In-Reply-To: <323107@nixpkgs.nixlore.dev>
References: <323107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323107#issuecomment-2197195894
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> otter.nvim doesn't actually depend on nvim-treesitter. It just lists it in its dependencies because it depends on the presence of tree-sitter parsers.
> 
> A lot of plugins to that.

Sure, but couldn't we argue that it therefore depends on nvim-treesitter anyway ?
