From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Mon, 19 May 2025 08:00:32 +0000
Message-ID: <400934.c2890015526@nixpkgs.nixlore.dev>
In-Reply-To: <400934@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#issuecomment-2890015526
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but I think the problem has been that "create a commit for each logical unit" has been to vague. All contributors should've read that phrase, yet there has never been an (albeit unwritten up to now) consensus about what that might actually mean in practice. Hence all of the contradicting "can you split" vs "can you squash" reviews.

I for one read "logical unit" as "a single package, module, test etc.", hence I started squashing all changes that related to the same package into one. But one might also read it as "well I added a single entry to `patches` so I better commit now", while the build might actually still be broken by that point (a bit hyperbolic but ok).

That's why I think there should be more examples. Not that `CONTRIBUTING.md` and all the other files it links too aren't big enough as of now - the onboarding process is already a tad lengthy if you want to do it "right" and basically finish all of `CONTRIBUTING.md` in one go before even forking the project - but I think that examples like mine above can go a long way to make things that may seem obvious to long-time contributors and committers actually be spelled out more precisely to avoid confusion. They could even go in a different file, something like `contributing-faq.md`, with a couple of `Q: I am in situation X, what do I do -> A: foo bar`.
