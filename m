From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: polymc
Date: Wed, 18 Dec 2024 20:29:15 +0000
Message-ID: <365781.c2552211253@nixpkgs.nixlore.dev>
In-Reply-To: <365781@nixpkgs.nixlore.dev>
References: <365781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365781#issuecomment-2552211253
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kaydax
> 
> > PolyMC does not support third party auth unless a player already owns an account and has added their paid account to the launcher.
> 
> You mean commit [19673a7](https://github.com/PolyMC/PolyMC/commit/19673a7d595793b113ab02eb444333387f407b10). This adds the `Launcher_STRICT_DRM` compile flag that is set to off by default. Does this mean that a PolyMC compiled without this this flag set to on would be breaking EULA?
> 
> Wouldn't it be better to have this check be baked into PolyMC by default without the ability to toggle it off or on at compile time?

Nothing really prevents you from launching Minecraft anyway since, surprise, it's just a .jar file
