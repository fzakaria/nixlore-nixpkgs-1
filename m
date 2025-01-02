From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: starship-sf64
Date: Thu, 02 Jan 2025 21:05:41 +0000
Message-ID: <370290.c2568377302@nixpkgs.nixlore.dev>
In-Reply-To: <370290@nixpkgs.nixlore.dev>
References: <370290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370290#issuecomment-2568377302
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant under `NixOS/dangerous` or something of the sort. We'll just have another NUR at this point.

Yes, that's what I'm suggesting. Call it nixpkgs-illegal or whatever you like and collect expressions for any package you like, regardless of its legality. License it as MIT and we can incorporate the expressions into Nixpkgs when we've reached consensus or have a strategic decision.

I don't really see a point in having that under the NixOS org; if we're at that point we probably might aswell allow those into Nixpkgs.

> If there was actually a major risk to Nixpkgs, then removing the current copyright-infringing packages would be a top priority.

The damage is already done. It's limited because it's (mostly) guarded behind unfree licenses, so at least we don't do any infringement ourselves on our infra but let's not venture deeper into this hole and step on any sleeping bears.

I see it like a somewhat contained fire. Of course we could spend significant effort to put it out but it's seemingly not doing any real damage right now. It very well could but we can't tell right now, we've never had such a fire before.

What we should not do regardless is to keep spraying gasoline at it. With my intentional gatekeeping, I'm attempting to to put a hold on that until we know whether having this huge-ass fire in our backyard is desirable.

***

I'd also like to add that this is not only a question of technical legality or practical risk but also ethics. Something to consider.

We could just as well argue for incorporating clearly pirated stuff into Nixpkgs; that there's not great harm etc. etc. but at that degree it's just clearly the wrong thing to do ethically and I think you'd agree to that. Decomps are a lesser degree of copyright violation but the same arguments apply on both sides in either case.
