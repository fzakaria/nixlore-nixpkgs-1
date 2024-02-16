From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] winePackages.{stable,unstable,staging}: * -> 9.0; winetricks: 20230212 -> 20240105
Date: Fri, 16 Feb 2024 13:54:50 +0000
Message-ID: <281905.c1948428860@nixpkgs.nixlore.dev>
In-Reply-To: <281905@nixpkgs.nixlore.dev>
References: <281905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281905#issuecomment-1948428860
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Could we make wine-staging support overrideAttrs with this too?
> > 
> > 
> > isn't that possible with overlays?
> 
> wine-staging supports & uses overrideDerivation not overrideAttrs currently:
> 
> https://github.com/NixOS/nixpkgs/blob/5d4dd2a3645c048ead9b28a761e7e9d7644c078c/pkgs/applications/emulators/wine/staging.nix#L10

did anyone do this btw?
