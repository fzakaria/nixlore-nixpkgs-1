From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATES: remove the package request template
Date: Wed, 16 Apr 2025 17:38:02 +0000
Message-ID: <391926.c2810263522@nixpkgs.nixlore.dev>
In-Reply-To: <391926@nixpkgs.nixlore.dev>
References: <391926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391926#issuecomment-2810263522
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This happens anyway; people don’t always search for other PRs just as they don’t always search for package request issues. (In fact, we’ve had multiple cases where the same software was merged and packaged twice in‐tree without anyone noticing!)

Which will be at worst amplified, at best not changed by moving requests to Discourse, and it *still* requires me to use Yet Another Service.

>Package requests are closed after packages are added, so I don’t think they add any value for tracking whether a package is maintained or not. 

I agree; however it is far easier to seek out the initial package request to find everything related to it (there tends to be a train of link backs through history) than to find it on Discourse where such things are far more easily lost.

>That said, NixOS has enough users that the use of this issue template basically meant we could expect a packaging request to exist eventually for essentially every piece of software in the world. That’s not really helpful since the Nixpkgs issue tracker is not well‐suited to keeping track of all software that exists.

I don't think it does; not really. Sure there will be a lot of requests, but I expect as a percentage of all software available it's likely quite a small percentage of it; though I'd love to see statistics about this.

>This PR was not meant as a referendum

I understand this. But maybe it should have been.


Regardless of everything else, the lack of the template has led to people opening their own issues: #398816 #398404 and others where they were closed with a simple "Nixpkgs is not accepting package requests any more" and a link to this pull request. 

This pull request that until discussion happened had no suggested alternative recourse, and since which requires them to drill down into the comments to discover that apparently Discourse is where they should do this now.

At the very least then, perhaps a more informative page explaining why (increased workload/abandoned/broken packages) and where to go instead (discourse) without having to dig into comments? A link so a specific place on Discourse?

I personally don't think removing the template is worth it, but if it's going to be gone, maximizing getting people where they should be going should probably be emphasized instead.
