From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: 1.4.3 -> 1.5.0
Date: Fri, 03 Jan 2025 22:47:33 +0000
Message-ID: <370707.c2569905809@nixpkgs.nixlore.dev>
In-Reply-To: <370707@nixpkgs.nixlore.dev>
References: <370707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370707#issuecomment-2569905809
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > ## `nixpkgs-review` result
> > > Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> > > Command: `nixpkgs-review pr 370707`
> > > ### `x86_64-linux`
> > > ❌ 2 packages failed to build:
> > 
> > 
> > Unrelated, but I tried to run nixpkgs-review and for over an hour it did not finish. I have 16GB or ram and a Ryzen 2600X. My machine is not old or slow. Since when does nixpkgs-review take so much memory and so much time to use? It wasn't like this ~3 years ago when I first got into Nix.
> 
> Local eval is very RAM hungry. I did a PoC to emit the data using builtins.trace to avoid having to collect all the stuff in one structure tho.
> 
> I run the reviews in a 32GB Ryzen 5 5600G tho

`nix build .#piston-cli` is not as hungry though. Also, what is a PoC?
