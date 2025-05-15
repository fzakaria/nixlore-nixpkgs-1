From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 00:20:01 +0000
Message-ID: <406825.rc2089935538@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2089793591@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2089793591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2089935538
X-GitHub-Login: emilazy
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

We only run eval on branch pushes to provide data for base branch comparisons.
