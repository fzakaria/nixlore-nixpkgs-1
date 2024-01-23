From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter markdown grammar update caused highlighting issue
Date: Tue, 23 Jan 2024 09:41:08 +0000
Message-ID: <282614.c1905664121@nixpkgs.nixlore.dev>
In-Reply-To: <282614@nixpkgs.nixlore.dev>
References: <282614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282614#issuecomment-1905664121
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nvim-treesitter/nvim-treesitter/pull/5895 changed the list of admissible capture names to more closely align with upstream tree-sitter and Helix, making sharing/adapting queries easier. This requires changes in colorschemes; see [CONTRIBUTING.md](https://github.com/nvim-treesitter/nvim-treesitter/blob/master/CONTRIBUTING.md#highlights) and the commit message https://github.com/nvim-treesitter/nvim-treesitter/commit/1ae9b0e4558fe7868f8cda2db65239cfb14836d0 for a detailed list of changes. If you cannot adapt your colorscheme (yet), pin nvim-treesitter at v0.9.2.

source: https://github.com/nvim-treesitter/nvim-treesitter/issues/2293
