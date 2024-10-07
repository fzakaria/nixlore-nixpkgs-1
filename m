From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 23:41:01 +0000
Message-ID: <336261.rc1791006828@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1790495074@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1790495074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1791006828
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners.yml b/.github/workflows/codeowners.yml
> @@ -0,0 +1,88 @@
> [...]
> +        EXPERIMENTAL_CHECKS: "avoid-shadowing"
> +
> +  # Request reviews from code owners
> +  request:
> +    name: Request
> +    runs-on: ubuntu-latest
> +    # Don't trigger on draft PRs
> +    if: ${{ ! github.event.pull_request.draft }}

Ohh, actually that's _super_ simple with the `DRY_MODE` being a thing now! I'll give it a try :D
