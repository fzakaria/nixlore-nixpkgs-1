From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.18.22 -> 0.18.23
Date: Thu, 25 Jul 2024 11:44:38 +0000
Message-ID: <329861.c2250129450@nixpkgs.nixlore.dev>
In-Reply-To: <329861@nixpkgs.nixlore.dev>
References: <329861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329861#issuecomment-2250129450
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also like to point that many people do follow this guideline

I'll quote myself from a moment ago on element

> if you do git log --grep "->" | wc -l and git log --grep "->" | rg -i "changelog" | wc -l you'll find that just 0.59% of version updates has a changelog footer (I know this is a flawed way to measure this, just to a zeroeth approximation)

Also

> I do appreciate your contribution, and don't mean to discourage you from doing so.

I assume as much, and assume this is in good faith, and I'm sure it could be valuable to add this, and I will strongly consider doing so. I also think it would be a good idea to have ryanbot add this automatically, since it already understands the `lib.meta.changelog` field. 

My point is more that this doesn't meerly "slip through" but is a generally *de facto* accepted practice to ignore in most cases, and that if this is something important to you or other people, it would make more sense to actually enforce this globally, e.g. with a ci check.

I feel like having it be this arbitrary makes is just like when it was normal for style nitpicking (which I did plenty of myself back then) was common practice. Tools like nixfmt solve this way better than uneven standars IMO.
