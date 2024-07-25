From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: bootstrap from source
Date: Thu, 25 Jul 2024 13:07:42 +0000
Message-ID: <324982.c2250279489@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982#issuecomment-2250279489
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be easier to go with LDC since it's already used at [dlang.nix](https://github.com/PetarKirov/dlang.nix) and is better up to date. It currently isn't bootstrapping either in Nixpkgs, but the compiler does support that.

And we'll get another perk switching compilers even before bootstrapping is supported: DMD gets optimised better and thus is faster for the user.
