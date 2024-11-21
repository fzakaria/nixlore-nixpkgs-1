From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Helix as NixOS Module
Date: Thu, 21 Nov 2024 19:50:36 +0000
Message-ID: <357573.c2492129590@nixpkgs.nixlore.dev>
In-Reply-To: <357573@nixpkgs.nixlore.dev>
References: <357573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357573#issuecomment-2492129590
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for what is worth, I see adding nixos modules for editors a bit like a defeat. We should be able to generate arbitrayr helix/neovim configs on the fly. Their main advantage is to generate some documentation in `man configuration.nix`.
I've created the neovim nixos module to work around shortcomings of the neovim wrapper (which is getting a lot better but not documented yet).I would find it more elegant to have a helix wrapper like helix.withConfig( { plugins = ... }). 

That's for the philosophical aspect, a nixos module might be the easiet in practice ^^''
