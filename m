From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Fri, 19 Jul 2024 16:43:51 +0000
Message-ID: <313440.c2239619168@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2239619168
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Worth mentioning explicit sync makes Firefox (and derivatives like Librewolf) crash on startup, in the meantime one would either not use this beta driver, or temporarily run Firefox through Xwayland by setting `MOZ_ENABLE_WAYLAND=0`.
> > 
> > 
> > Wow, this is still an issue with the current Firefox version 🥲
> 
> This will be fixed for the 130 version of firefox
> 
> https://bugzilla.mozilla.org/show_bug.cgi?id=1898476

I'm aware of this, but considering 128 was only released 10 days ago and that there is always one release per month, we will have 130 in two months...
