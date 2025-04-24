From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: 1.0.0-alpha.6 -> 1.0.0-alpha.7
Date: Thu, 24 Apr 2025 21:05:13 +0000
Message-ID: <401497.c2828857097@nixpkgs.nixlore.dev>
In-Reply-To: <401497@nixpkgs.nixlore.dev>
References: <401497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401497#issuecomment-2828857097
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I don't think that makes sense — they're not co-authors for the Nixpkgs commits.
> > > 
> > > 
> > > fair enough, maybe not coauthors. i thought those changes should receive some attribution.
> > 
> > 
> > Again, what fixes? I don't follow.
> 
> I was referring to changes like the dconf path in cosmic-session which I opened a PR for in nixos-cosmic, but I assume you changed that yourself.

Yeah that dconf fix was trivial. Didn't notice your PR in nixos-cosmic. I don't care about my attribution. If adding you is what you want, I'd be happy to, but I am not sure _how_.

> 
> There are other fixes made it nixos-cosmic between the last alpha and now, like setting env.ORCA in cosmic-session, that I assume we'll want to copy into this PR.

I'll look into what changes system76 have made later on. For now, this should be enough for a version bump :)
