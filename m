From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Thu, 20 Feb 2025 17:57:28 +0000
Message-ID: <382282.c2672260941@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2672260941
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > staging given the amount of rebuilds.
> > I'll hopefully get to it this afternoon.
> 
> If we go staging for 24.11, we should certainly wait for the the tags to appear tomorrow, so we don't have to touch it twice. There will certainly not be a difference for how fast this reaches release-24.11.

I opened #383713 to replace the commits from here with the now pushed tags.

@Ma27 are you going to do the backport?

I'll look into the darwin issue now. Edit: Seems like that was resolved by retriggering the flaky build, at least for now.
