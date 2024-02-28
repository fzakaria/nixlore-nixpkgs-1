From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Wed, 28 Feb 2024 20:10:16 +0000
Message-ID: <286522.c1969798060@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1969798060
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I asked this on Reddit but I thought it may be helpful to ask here too:
> 
> My system is built on 23.11, and I get that KDE 6 won't be "backported" to that, so I would have to use unstable.
> 
> My OS config is set up via flakes, so is it possible for me to keep 23.11 for everything but yet still have an unstable-based input to run declare `services.xserver.desktopManager.plasma6.enable = true;` ?
> 
> I'm still relatively new to Nix(OS) so I'm not sure what all things are (im)possible.
> 
> Otherwise I could change my NixOS input from 23.11 to unstable but ideally I'd rather not.

You could, but you provably don't want to.
