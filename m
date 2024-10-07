From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 16:00:06 +0000
Message-ID: <336261.rc1790495074@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.87a2986c1ab8@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.87a2986c1ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1790495074
X-GitHub-Login: philiptaron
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

Future: I'd love it if this left a review comment telling me who it _would_ add, because the "🌙" icon thing from the default GitHub UI will be disabled.
