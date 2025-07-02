From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 12:09:05 +0000
Message-ID: <421104.rc2179888026@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2179888026
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +642,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> +Committers typically assess three aspects:
>  
> -1. Whether the change's intention is necessary and desirable
> -2. Whether the code quality of your changes is good
> -3. Whether the artefacts produced by the code are good
> +1. Whether the change's intention is necessary and desirable.
> +2. Whether the code quality of your changes is good.
> +3. Whether the produced artifacts are good.

This last bullet point feels _very_ vague. I'm not convinced "artifacts" is a useful term here to communicate what it's trying to say.

I'm not even sure whether it's saying "packages built" or "the final code, after applying the PR's patches", or something else...

Not really an issue with your change, just that the existing wording is poor.

I believe the three bullet points are trying to say:

1. intention/motivation/justification necessity/desirability
2. patches/diff quality
3. final/merged quality

But I'm not 100% sure.
