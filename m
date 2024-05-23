From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LunarVim: `nvim-treesitter` error
Date: Thu, 23 May 2024 00:05:21 +0000
Message-ID: <312971.c2125967142@nixpkgs.nixlore.dev>
In-Reply-To: <312971@nixpkgs.nixlore.dev>
References: <312971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312971#issuecomment-2125967142
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @arevno and @Luis-Marins, for confirming the issue. Salim, the main dev of LunarVim, said on their Discord:

![image](https://github.com/NixOS/nixpkgs/assets/394089/00b487f2-247d-425e-b081-5e305d4fc4f8)

@lebensterben Given what Salim said, I propose:
1. Pinning the `neovim` package version in your package to 0.95 will solve the issues for now.
2. Creating a new package `lunarvim-nightly` so folks can still use Neovim 0.10 if they prefer that.

I'll be more than glad to lend a hand. I'd love to learn what you think!

Thanks
