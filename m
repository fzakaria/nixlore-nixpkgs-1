From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atf
Date: Sat, 03 May 2025 15:38:56 +0000
Message-ID: <399767.c2848679213@nixpkgs.nixlore.dev>
In-Reply-To: <399767@nixpkgs.nixlore.dev>
References: <399767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399767#issuecomment-2848679213
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You know what, I just tried to build `atf` again and got the error... I'm gonna reopen this since others are having the same problem.
> 
> Just curious [@balloch](https://github.com/balloch) [@btobolaski](https://github.com/btobolaski) , are you getting the exact same hash as me?
> 
> `sha256-Uvi2/iZM1AfmBX+05fzNUlfSBSrGw0c3SE1qKyLa2Zo=`

I am:

```
error: hash mismatch in fixed-output derivation '/nix/store/hv8s593bnfdslcazyylmg2g5g03d0rsk-source.drv':
         specified: sha256-vZfBk/lH+04d3NbTUYjAaxwGFHtnagl/kY04hgkE4Iw=
            got:    sha256-Uvi2/iZM1AfmBX+05fzNUlfSBSrGw0c3SE1qKyLa2Zo=
error: 1 dependencies of derivation '/nix/store/7ay25rm7dkx1fcy09ikxpf11mnlywrcp-atf-0.22.drv' failed to build
```
