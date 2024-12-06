From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new-lg4ff: 0.4.0 -> 0-unstable-2024-11-25
Date: Fri, 06 Dec 2024 01:57:26 +0000
Message-ID: <360385.c2521919310@nixpkgs.nixlore.dev>
In-Reply-To: <360385@nixpkgs.nixlore.dev>
References: <360385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360385#issuecomment-2521919310
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi. Does it look good?
> 
> I don't know how to properly test it on my system with the module, but it builds at least.

I don't know the Nix-y way to do it either. 
I upgraded my kernel to 6.12 and then manually added the module with `sudo insmod hid-logitech-new.ko`.
It worked with my Wheel.
