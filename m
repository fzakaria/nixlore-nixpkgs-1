From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 13:56:17 +0000
Message-ID: <421104.rc2180134802@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2177334113@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2177334113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2180134802
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -236,130 +242,124 @@ git push origin feature --force-with-lease
> [...]
> +> Ensure the commits exist on the master branch.
>  > In the case of squashed or rebased merges, the commit hash will change and the new commits can be found in the merge message at the bottom of the master pull request.
> 
>  - In the pull request description, link to the original pull request to `master`.
>    The pull request title should include `[YY.MM]` matching the release you're backporting to.
> 
> -- When the backport pull request is merged and you have the necessary privileges you can also replace the label `9.needs: port to stable` with `8.has: port to stable` on the original pull request.
> +- When the backport is merged and you have the necessary privileges you can also replace the label `9.needs: port to stable` with `8.has: port to stable` on the original pull request.

> Isn't this done automatically?
> 
> Also, don't we currently apply the label when a backport is opened, not when it is merged?

Yes. I stumbled upon this as well, but it's probably OK to just outright remove it at this stage. We do this automatically and different.

Since the backport tutorial does not deal with "the automatic backport had a conflict, what do I do?", we don't need to put a mention of "when to add the label manually" anywhere.
