From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Thu, 28 Nov 2024 07:36:59 +0000
Message-ID: <359704.rc1861646203@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1861643825@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1861643825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1861646203
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -1,6 +1,15 @@
> [...]
> +  push:
> +    # Keep this synced with ci/request-reviews/dev-branches.txt
> +    branches:
> +      - master
> +      - staging
> +      - release-*
> +      - staging-*
> +      - haskell-updates

https://github.com/NixOS/nixpkgs/pull/359756
