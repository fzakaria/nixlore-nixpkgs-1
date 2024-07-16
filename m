From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Tue, 16 Jul 2024 15:15:27 +0000
Message-ID: <312050.c2231194334@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2231194334
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I took a look at a few plugins in the luarocks csv, namely gitsigns.nvim, nvim-cmp, rustaceanvim and all of those are also in the generated vim plugin list. Are these luarock packages used anywhere?

They exist just to be converted into neovim plugins via `buildNeovimPlugin`. `buildNeovimPlugin` just installs the lua package with a different luarocks config that works natively with neovim.

There has been a lot of improvements on the neovim and lua side in the last nixos release (and in the neovim plugin ecosystem in part thanks to neorocks) and I think we can do much better in terms of UX on the nix side. I've had ideas for years but this takes time :'(
