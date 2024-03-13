From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bitcoind` doesn't have wallet methods enabled
Date: Wed, 13 Mar 2024 23:55:46 +0000
Message-ID: <295444.c1996135873@nixpkgs.nixlore.dev>
In-Reply-To: <295444@nixpkgs.nixlore.dev>
References: <295444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295444#issuecomment-1996135873
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but anyways, yes, my entire setup is coming from nixpkgs.
> 
> How do you install bitcoind?

I just drop a `nix-shell`:
```
# nix-shell -p bitcoin
$ bitcoind
```
