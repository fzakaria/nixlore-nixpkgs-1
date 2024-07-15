From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Mon, 15 Jul 2024 21:16:38 +0000
Message-ID: <327438.c2229456912@nixpkgs.nixlore.dev>
In-Reply-To: <327438@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#issuecomment-2229456912
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The GitHub search has disappointed me...
> 
> https://github.com/NixOS/nixpkgs/pulls?q=openmpi%205.0
> 

Yep, finding things in this big list of PRs becomes increasingly difficult.

> @markuskowa perhaps you'd be interested in incorporating the changes here into #275796 ? The declarative approach in the reformat commit in this PR is a significant improvement IMO.

Yes, although the update PR is already quite big (mostly due to the split output/.dev feature). I would like to get the update merged. This has been sitting around for way too long. I could easily integrate the `finalAttrs` and the `withFeatureAs/enableFeature`. More changes could go in a follow-up PR?
