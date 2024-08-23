From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Fri, 23 Aug 2024 13:46:10 +0000
Message-ID: <332580.c2307132799@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2307132799
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BirdeeHub can we avoid mentioning nixCats and focus on the problem here ? 

> I believe that if we need to copy them in, we also need to stop nvim-treesitter from vendoring them in for us. Or go back to not copying them in.

I dont think it's questionable here: if nvim-treesitter provides them so we must provide them, we are not half-installing software.
If the problem is actually the one I mentioned, our fault lies in mixing a dev version of nvim-treesitter with a stable version of neovim.
