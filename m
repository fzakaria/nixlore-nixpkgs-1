From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: 1.0.0-alpha.6 -> 1.0.0-alpha.7
Date: Thu, 24 Apr 2025 20:57:08 +0000
Message-ID: <401497.c2828841897@nixpkgs.nixlore.dev>
In-Reply-To: <401497@nixpkgs.nixlore.dev>
References: <401497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401497#issuecomment-2828841897
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I don't think that makes sense — they're not co-authors for the Nixpkgs commits.
> > 
> > 
> > fair enough, maybe not coauthors. i thought those changes should receive some attribution.
> 
> Again, what fixes? I don't follow.

I was referring to changes like the dconf path in cosmic-session which I opened a PR for in nixos-cosmic, but I assume you changed that yourself.

There are other fixes added into nixos-cosmic between the last alpha and now, like setting env.ORCA in cosmic-session, that I assume we'll want to copy into this PR.
