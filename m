From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 21:39:20 +0000
Message-ID: <406825.rc2089793591@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2089793591
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/release-checks.yml b/.github/workflows/release-checks.yml
> @@ -0,0 +1,160 @@
> [...]
> +    # Keep this synced with ci/request-reviews/dev-branches.txt
> +    branches:
> +      - master
> +      - staging
> +      - release-*
> +      - staging-*
> +      - haskell-updates
> +      - python-updates

If my understanding about fetching the comparison from the same PR is correct, then we don't need to run this on `push` - that was what really confused me.

```suggestion
```
