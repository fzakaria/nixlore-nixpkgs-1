From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Fri, 30 May 2025 22:01:20 +0000
Message-ID: <411160.rc2116716956@nixpkgs.nixlore.dev>
In-Reply-To: <411160.rc2116544166@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev> <411160.rc2116544166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#discussion_r2116716956
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml
> @@ -0,0 +1,92 @@
> [...]
> +
> +on:
> +  pull_request:
> +    paths:
> +      - .github/workflows/reviews.yml
> +  pull_request_target:
> +    types: [ready_for_review]
> +  workflow_call:

I added something along those lines before the "wait for comparison to be done" step.
