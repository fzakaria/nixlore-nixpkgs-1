From: "LennyMcLennington" <LennyMcLennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: polymc
Date: Wed, 18 Dec 2024 20:26:09 +0000
Message-ID: <365781.c2552206483@nixpkgs.nixlore.dev>
In-Reply-To: <365781@nixpkgs.nixlore.dev>
References: <365781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365781#issuecomment-2552206483
X-GitHub-Login: LennyMcLennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > PolyMC does not support third party auth unless a player already owns an account and has added their paid account to the launcher.
> 
> You mean commit [19673a7](https://github.com/PolyMC/PolyMC/commit/19673a7d595793b113ab02eb444333387f407b10). This adds the `Launcher_STRICT_DRM` compile flag that is set to off by default. Does this mean that a PolyMC compiled without this this flag set to on would be breaking EULA?
> 
> Wouldn't it be better to have this check be baked into PolyMC by default without the ability to toggle it off or on at compile time?

@normalcea We believe in user freedom, it makes no sense to impose an arbitrary DRM restrictions (which generally hurt legitimate users more than anyone else) in a libre software project. The only reason it's even kept as a compile time option is in order to comply with some distribution platforms potentially requiring it to be set.

If Mojang actually cared about this, they would require you to be signed in to download the game at the very least, and if nixpkgs cared about respecting the EULAs of proprietary network services then it wouldn't distribute yt-dlp and numerous custom Discord clients.
