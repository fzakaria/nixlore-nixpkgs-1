From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Tue, 23 Jan 2024 10:46:33 +0000
Message-ID: <282927.c1905775413@nixpkgs.nixlore.dev>
In-Reply-To: <282927@nixpkgs.nixlore.dev>
References: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927#issuecomment-1905775413
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's because nvim-treesitter brings its own queries that override neovim's ones. And queries are tied to a grammar. Newer queries with old grammars wreck havoc
