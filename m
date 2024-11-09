From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sat, 09 Nov 2024 13:59:01 +0000
Message-ID: <306767.c2466228336@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2466228336
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu I won't reply to your answers point by point because it feels too argumentative, and I don't want my answer to give this feeling.

I think the main points are:
1. the decompilation projects have a reasonable chance of being illegal (derivative of copyrighted material) 
2. the distribution of build scripts for those decompilation projects have a chance of being considered helping 1, which might be enough to be illegal too
3. point 2. might still hold even though those games can't work on their own without the user providing the original ROM (supposedly legally acquired, like myself)
4. if the previous points are true, or some company thinks they are, there's a chance they could take action againt those projects
5. if 4. happens, there's a chance they might also take action against NixOS/Nixpkgs
6. GitHub/Microsoft might follow up and take down Nixpkgs (in the top 20 most active repos) before requesting the maintainers to remove the offending package.

I think everyone can agree with those points.

The divergence is about how likely all those points are to happen, and if that's enough to warrant preemptive self-censuring.

I read the good points from your answer and from matrix and have many counterarguments, but it's not important.
If I had some responsibility for Nixpkgs I would consider the risks more than low enough, but I'm not in that position.

Considering the massive number of Nixpkgs expressions that could be considered as helping the user build/do illegal things (at least in the US and Netherlands/EU), I see two solutions to purge them from Nixpkgs:
- let the maintainers host them individually in personal flakes
- group them on separate repo (in a separate gitub orga, or even on a self-hosted website), while duplicating how Nixpkgs maintenance work (guidelines, processes, maintainers, test bots etc) 

I would be happy if we could materialize the second solution to keep a standard of high quality and discoverability. The downside is that this would make a more obvious target to strike, but fortunately, it wouldn't affect Nixpkgs.
