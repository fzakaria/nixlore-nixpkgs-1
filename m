From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Mon, 15 Jul 2024 11:03:46 +0000
Message-ID: <312050.c2228237579@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2228237579
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either you convert luaPackages.middleclass to a neovim plugin...

@teto thanks this worked well, I updated #312311.

NURR seems interesting, I will look into it later. If this will be the preferred way of packaging neovim plugins with dependencies, should we start migrating plugins to luarocks?
