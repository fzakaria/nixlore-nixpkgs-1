From: "andar1an" <andar1an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] update etcher version - will update to electron v25
Date: Fri, 15 Dec 2023 16:58:10 +0000
Message-ID: <274476.c1858194286@nixpkgs.nixlore.dev>
In-Reply-To: <274476@nixpkgs.nixlore.dev>
References: <274476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274476#issuecomment-1858194286
X-GitHub-Login: andar1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Update: I think I need to update the electron dependency version somehow in the PR. Local path works in flake, but still reverences v19.1.9. Looking into now, but I don't see how the dependency version is determined yet in etcher default.nix. I do see electron passed in as input though, so will trace.
> 
> For doing this, you also have to change `electron_19` to `electron_25` somewhere in the `pkgs/top-level/all-packages.nix`.
> 
> But what's interesting is that you've discovered that Electron 1.18.13 works with Electron 19. I'll check whether this is the case on my machine, and if it is, we can definitely do the upgrade.

I need to learn about all-packages.nix now, but was hoping this upgrade would move etcher to electron 25 also.
