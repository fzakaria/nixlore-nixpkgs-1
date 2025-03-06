From: "Nindouja" <Nindouja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adding maintainers for managarr
Date: Thu, 06 Mar 2025 22:53:16 +0000
Message-ID: <387723.c2705119080@nixpkgs.nixlore.dev>
In-Reply-To: <387723@nixpkgs.nixlore.dev>
References: <387723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387723#issuecomment-2705119080
X-GitHub-Login: Nindouja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the infos @drupol. I admit I rush the PR and I can see how it's lacking in details.

The idea was to add maintainers specifically for the `managarr` package. So we would be adopting the package indeed.
* @Dark-Alex-17 is the owner of the package but does not use nixos daily
* I am myself planing to contribute to that package and try to maintain it up to date on nixpkgs

The package is already in nixpkgs, so there is nothing for us to do there right now. @Dark-Alex-17 published a new version recently, and before it was merged, I was looking into ways to make it so. And adding ourselves to the maintainers list should unlock the power to invoke the auto merge command next time.

In the future I may contribute again for small things related to my needs like I did in #352979


If you confirm that reopening a PR with the same 2 commits is the way to go, I'll do so. Otherwise, I'll gladly take any direction into the right way.
