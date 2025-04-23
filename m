From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Wed, 23 Apr 2025 10:02:26 +0000
Message-ID: <400934.rc2055706854@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2054867150@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2054867150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2055706854
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
>  ## Commit conventions
>  [commit-conventions]: #commit-conventions
>  
> -- Create a commit for each logical unit.
> +- A commit should _only_ be split into more commits if it's not independent and understandable by itself.

> While I think this is a very valuable principle in general, it’s difficult to consistently uphold in Nixpkgs.

Could we still strongly suggest this approach? Aka "commits should *usually* stand alone, except when doing big treewides" or something like that?

That's because in the majority of cases it is a really good approach to take.
