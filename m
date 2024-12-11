From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-24.11 no ordering with samba module settings
Date: Wed, 11 Dec 2024 03:22:44 +0000
Message-ID: <357829.c2533540676@nixpkgs.nixlore.dev>
In-Reply-To: <357829@nixpkgs.nixlore.dev>
References: <357829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357829#issuecomment-2533540676
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I see it like this, the issue currently is the mapping function settings -> text, the settings idea itself is good. Since we need a order-preserving mapping function for more complex setups [...]
> 
> It is conceivable that a user might want to have multiple include directives in one block - just order preservation might not be enough.

Oh that fair. Might not be suitable to use a map then.

Also, I got sidetracked from this. I did make a patch but am not familiar with the testing/PR process and will not have time short term to look more into it. Feel free to use it if it is easily usable: https://github.com/kkt4/nixpkgs/tree/patch-1
