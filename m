From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hoppscotch (self-hosted, not desktop electron app)
Date: Thu, 16 Nov 2023 11:21:38 +0000
Message-ID: <261872.c1814252333@nixpkgs.nixlore.dev>
In-Reply-To: <261872@nixpkgs.nixlore.dev>
References: <261872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261872#issuecomment-1814252333
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'll discuss this with the devs; currently, I have no idea how something like that would be packaged.
> 
> just like miniflux is packaged. it's a service that runs via systemd and available as a self-hosted web app.
> 
> A package like this: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/miniflux.nix
> 
> But using this stuff: https://raw.githubusercontent.com/hoppscotch/hoppscotch/main/docker-compose.yml

I'll look into it; although I'll get quite busy soon so no promises on this from my end. Any maintainer may feel free to package it themselves early.
