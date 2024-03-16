From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parser for wrapper
Date: Sat, 16 Mar 2024 13:01:38 +0000
Message-ID: <291678.c2001980750@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-2001980750
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but you are referencing the development version of neovim ?!
and even then should be picked up by the flake see https://github.com/neovim/neovim/blob/master/contrib/flake.nix.
If it's not the case let's fix the flake. Please dont submit a PR to neovim/neovim though, I've convened with other core neovim contributors to move the flake to https://github.com/nix-community/neovim-nightly-overlay since nix PRs are unrelated to neovim PRs. Happy to have anyone take that over though.
Whatever grammar you use, installing nvim-treesitter will pollute your queries.
@mrcjkb is doing an awesomework to have per grammar install in https://github.com/nvim-neorocks/rocks.nvim/ so please keep an eye on that.
