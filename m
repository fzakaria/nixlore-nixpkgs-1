From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Mon, 30 Jun 2025 07:37:34 +0000
Message-ID: <421104.rc2174425384@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2174029047@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2174029047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2174425384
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
> +One example is, if the number of rebuilds is too large for the target branch.

"target base branch"? It was only "target branch" before as well. We should either call it "target branch" or "base branch" - but both won't really work. I think in this case "target" branch is correct.
