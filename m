From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.middleclass: build from lua package; vimPlugins.{animation,windows}-nvim: fix deps
Date: Fri, 23 Aug 2024 11:41:42 +0000
Message-ID: <312311.c2306915129@nixpkgs.nixlore.dev>
In-Reply-To: <312311@nixpkgs.nixlore.dev>
References: <312311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312311#issuecomment-2306915129
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference these are now available on luarocks:
https://luarocks.org/modules/neorocks/animation.nvim
https://luarocks.org/modules/neorocks/windows.nvim

It's a bit tough to add luarocks-based neovim plugins at the moment (trying to address that in https://github.com/NixOS/nixpkgs/issues/335931) and since you've spent time on this, I am ok to merge if anyone confirms this makes animation.nvim work . @PerchunPak have you tested it ?
