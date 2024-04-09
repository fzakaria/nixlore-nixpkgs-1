From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parser for wrapper
Date: Tue, 09 Apr 2024 20:57:28 +0000
Message-ID: <291678.c2046035519@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-2046035519
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We still have the problem of outdated bundled treesitter parsers.

I don't see that as a problem. See [this comment](https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-1965495371):

> you must be careful about how you setup your runtimepath such that nvim-treesitter grammars override both the queries and the libraries

nvim-treesitter is a plugin. How neovim-unwrapped is built shouldn't depend on a plugin.
