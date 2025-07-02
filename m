From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 14:10:53 +0000
Message-ID: <421104.rc2180169090@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2177327556@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2177327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2180169090
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -185,31 +190,32 @@ Review uncommitted changes:
> [...]
> +Everyone should read and understand these standards before submitting a pull request.
>  
>  ### Rebasing between branches (i.e. from master to staging)
>  [rebase]: #rebasing-between-branches-ie-from-master-to-staging
>  
> -From time to time, changes between branches must be rebased, for example, if the number of new rebuilds they would cause is too large for the target branch.
> +Sometimes, changes must be rebased between branches.
> +One example is, if the number of rebuilds caused is too large for the target branch.

Merge request! :)

Anyway, yes. We should think about this, but this would require changing it in more places, so we should do it in a different commit.

We'll either need to *define* what *we* mean by base and target, or we need to change to GitHub's terminology.
