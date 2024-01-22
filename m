From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Mon, 22 Jan 2024 21:10:11 +0000
Message-ID: <282927.c1904822279@nixpkgs.nixlore.dev>
In-Reply-To: <282927@nixpkgs.nixlore.dev>
References: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927#issuecomment-1904822279
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I run neovim nightly I am not sure about nixpkgs'  status but I had this issue and I installed the treesitter grammars imperatively, via nvim-treesitter's `:TSInstall`. Make sure the nvim-treesitter's queries appear before neovim's. 

The versioning of tree-sitter grammars is really not great but I hope we eventually improve that. The convergence of queries between helix and neovim is already a good first step.
