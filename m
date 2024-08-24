From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins: add ddc.vim and related plugins
Date: Sat, 24 Aug 2024 09:57:07 +0000
Message-ID: <293289.c2308290529@nixpkgs.nixlore.dev>
In-Reply-To: <293289@nixpkgs.nixlore.dev>
References: <293289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293289#issuecomment-2308290529
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's indeed the [`g:denops#deno`](https://github.com/vim-denops/denops.vim/blob/45b8a1c45fe06e95538fc701ee7d6e3cc5335659/doc/denops.txt#L105C2-L105C15) setting, so people can override it if they want that way.

The current approach feels nice to me, since changing that external config's default value via adding an extra autoload file or such would, well, change the observable default value.
