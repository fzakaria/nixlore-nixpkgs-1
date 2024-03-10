From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: unable to use tree-sitter because of the bundled parsers
Date: Sun, 10 Mar 2024 15:46:12 +0000
Message-ID: <294529.c1987273975@nixpkgs.nixlore.dev>
In-Reply-To: <294529@nixpkgs.nixlore.dev>
References: <294529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294529#issuecomment-1987273975
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs' version of Neovim bundles several treesitter parsers but treesitter doesn't support multiple parser locations so it crashes 

it does, it doesn't like mismatched grammar and queries, see my answer at 
https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-1965495371
