From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Thu, 03 Apr 2025 12:23:14 +0000
Message-ID: <395113.c2775618966@nixpkgs.nixlore.dev>
In-Reply-To: <395113@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#issuecomment-2775618966
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not clear what we're comparing. Any chance we could put up reports for these?
> 
>     1. evaluating (all?) packages
> 
>     2. a realistic desktop configuration
> 
> 
> Bonus points: 3. a basic server configuration
> 
> This would help with evaluating the performance of NixOS in a realistic way, instead of extrapolating from some sort of mixed run.

The details get tricky as to what exactly gets evaluated, but for now I think it's best to just link to https://github.com/NixOS/nixpkgs/tree/master/ci/eval#readme, which allows people to reproduce stats (though not the comparison) locally. I am in favor of updating the readme with better information in future work.
