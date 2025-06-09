From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.yazi: Duplicate yazi-25.5.28 derivations when enabling programs.yazi.enable in NixOS 25.05
Date: Mon, 09 Jun 2025 12:22:51 +0000
Message-ID: <415094.c2955638578@nixpkgs.nixlore.dev>
In-Reply-To: <415094@nixpkgs.nixlore.dev>
References: <415094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415094#issuecomment-2955638578
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @eclairevoyant -- thanks for your reply.

> This isn't a bug... one (wrapped) depends on the other (unwrapped)

Thanks for clarifying this. I will recheck the package to try to make more sense of it. 

> 
> > 4. Check the Nix store: `ls /nix/store/*yazi*`
> 
> Also that's not how to inspect the store, you need to look at one generation at a time.

I checked the packages' dependencies and noticed the intertwined dependencies, but seeing both `vendor-staging.drv` and `vendor.drv` definitely confused me.

Could you quickly share, or point me to the right place where to learn how to inspect packages like this one correctly?
