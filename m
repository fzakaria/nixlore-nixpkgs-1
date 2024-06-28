From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.otter-nvim: add dependencies
Date: Fri, 28 Jun 2024 15:53:13 +0000
Message-ID: <323107.c2197220657@nixpkgs.nixlore.dev>
In-Reply-To: <323107@nixpkgs.nixlore.dev>
References: <323107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323107#issuecomment-2197220657
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, but couldn't we argue that it therefore depends on nvim-treesitter anyway ?

No, because:

- nvim-treesitter isn't the only way to install grammars. 
- Some grammars are bundled with Neovim.
- In nixpkgs, nvim-treesitter as a dependency without any grammars would be useless.
  This would be equivalent to saying all LSP related plugins depend on mason.nvim.
