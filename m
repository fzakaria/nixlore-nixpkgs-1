From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Mon, 18 Nov 2024 17:36:43 +0000
Message-ID: <356274.c2483700575@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2483700575
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This had no effect 

This doesn't make much sense.

https://github.com/NixOS/nixpkgs/blob/45533e4b16bcdafbd28eec81cc959028e8e9982c/pkgs/applications/editors/neovim/utils.nix#L179

I specifically specify `vimPlugins.nvim-treesitter.grammarPlugins` so it takes grammars ONLY from nixpkgs. If you don't do an override for this attribute (like [here](https://github.com/nvim-neorg/nixpkgs-neorg-overlay/pull/11/files#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0L54-R55)), this error can't occur. And I can't find an override in your config

Could OP (@ndean-bdaii) post a full log with `--show-trace`?
