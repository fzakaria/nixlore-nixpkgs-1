From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Mon, 09 Jun 2025 20:21:20 +0000
Message-ID: <415259.rc2136441655@nixpkgs.nixlore.dev>
In-Reply-To: <415259.rc2135540588@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.rc2135540588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2136441655
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review-dismissed.yml b/.github/workflows/review-dismissed.yml
> @@ -0,0 +1,13 @@
> [...]
> +
> +permissions: {}
> +
> +jobs:
> +  trigger:
> +    runs-on: ubuntu-24.04-arm
> +    steps:
> +      - run: echo This is a no-op only used as a trigger for workflow_run.

Yeah, I didn't want to mention `dismissed-review.yml` explicitly, because it is also used by `labels.yml` in the next step. So this runs risk of getting out of date quickly if more `workflow_run`'s make use of it.
