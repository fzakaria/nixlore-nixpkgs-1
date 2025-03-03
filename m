From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic-unwrapped: 2.15.2 -> 2.16.0
Date: Mon, 03 Mar 2025 01:24:57 +0000
Message-ID: <386424.c2693050667@nixpkgs.nixlore.dev>
In-Reply-To: <386424@nixpkgs.nixlore.dev>
References: <386424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386424#issuecomment-2693050667
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should `umu-launcher` be added to the fhsEnv? [Heroic-Games-Launcher/HeroicGamesLauncher#4175](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/pull/4175)
> > I have it installed system-wide so didn't take this into account initially.
> 
> I think so, I thought it would be already added, since this was the default behavior for a while now

It was opt-in before v2.16, which is why I did not add it earlier.
