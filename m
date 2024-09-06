From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: collate grammars
Date: Fri, 06 Sep 2024 21:03:18 +0000
Message-ID: <319233.c2334806197@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2334806197
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this change causes my neovim to not detect any grammars. Both [my treesitter configuration](https://github.com/obreitwi/dot_nixos/blob/edc8462e278324df855c874f13a20f28a5b01a60/modules/home/neovim/treesitter.nix#L9-L28), but also `nvim-treesitter.withAllGrammars` do not work anymore.

By that I mean that `:checkhealth nvim-treesitter` does not detect any grammars being installed. Simply [reverting the PR](https://github.com/obreitwi/dot_nixos/commit/9f7049cda9a938bcb2ab723efb61077a5b1de67b) resolves the issue for me.

Once I have time, I will investigate further.
