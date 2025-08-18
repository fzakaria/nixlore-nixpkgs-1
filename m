From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 18 Aug 2025 07:54:56 +0000
Message-ID: <419255.c3195544509@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3195544509
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Too much splitting would probably create a bunch additional effort. I would like to find a good balance.

Yes that's right. I am aware that it creates another additional effort from your side. But ultimately reviewability has to win, if we don't want this PR to sit around forever. 

> Then I would create the fetcher PR first, then the builder PR and lastly the docs PR.

Yes, agreed - I also think the right order would be:

1. fetcher PR, but include the architecture design document for it in order for people see how it all comes together.
This is probably the most important one, and should take extra care, since it introduces a new FOD fetcher.
2. builder PR
3. docs PR

In every PR include a reference to this PR and vice versa.

> No, i tried to implement an "import from lockfile" functionality, but ultimately it was infeasible.

I think the design documents need to be updated to strictly show whats part of the PR to avoid any possible confusion.
Its good to have a plan for the future, but i would leave that out, or make it a seperate picture.
