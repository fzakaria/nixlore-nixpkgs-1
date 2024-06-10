From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.luasnip: add jsregexp dependency
Date: Mon, 10 Jun 2024 23:07:56 +0000
Message-ID: <311386.c2159456421@nixpkgs.nixlore.dev>
In-Reply-To: <311386@nixpkgs.nixlore.dev>
References: <311386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311386#issuecomment-2159456421
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does this work for you ? I was trying to come up with a proper solution when I saw jsregexp pulled in the packpath folder as a lua plugin rather than a neovim plugin such that nvim shouldn't load it ? As a quickfix you can call buildNeovimPlugin on it to convert the lua package into a vim plugin visible by neovim.
