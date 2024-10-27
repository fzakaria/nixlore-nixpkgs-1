From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sun, 27 Oct 2024 20:46:38 +0000
Message-ID: <347222.c2440169637@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2440169637
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > @Eveeifyeve : It was in response to my previous post:
> 
> > > > > > Tried it on another machine with a Ryzen 7 4800U and 32 GB ram (30.7 available due to iGPU), just to see if lesser cores does change the outcome (24 vs 16 threads). It crashed the system due to no available ram.
> 
> > > > > > Is there a way to limit the parallel build processes somehow and since surfer is still in prerelease/prototype stage, shouldn't the recommended build method be used?
> 
> > > > > 
> 
> > > > > 
> 
> > > > > Running `nix-build -A firefox` just copys it from https://cache.nixos.org
> 
> > > > 
> 
> > > > 
> 
> > > > Not if you clone this pr locally.
> 
> > > 
> 
> > > 
> 
> > > I ran the command in the repo I failed to build zen-browser in, running `nix-build -A firefox` anywhere else does not work anyway.
> 
> > 
> 
> > Flake or no flake system config?
> 
> 
> 
> no flake

Do you have a channel set?
Idk what the issue is but i am using a flake system config and it works fine. Idk what the problem is, does anyone know the issue that is not using a flake based config?
