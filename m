From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Mon, 30 Jun 2025 00:42:29 +0000
Message-ID: <421104.rc2174029875@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2174029875
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -185,31 +190,32 @@ Review uncommitted changes:
> [...]
> -From time to time, changes between branches must be rebased, for example, if the number of new rebuilds they would cause is too large for the target branch.
> +Sometimes, changes must be rebased between branches.
> +One example is, if the number of rebuilds is too large for the target branch.
>  
> -In the following example, we assume that the current branch, called `feature`, is based on `master`, and we rebase it onto the merge base between `master` and `staging` so that the PR can be retargeted to `staging`.
> -The example uses `upstream` as the remote for `NixOS/nixpkgs.git` while `origin` is the remote you are pushing to.
> +In the following, the current `feature` branch is based on `master`, and we rebase it to have the PR target `staging`.
> +We rebase on the merge base between `master` and `staging` to avoid too many local rebuilds.

```suggestion
We rebase on the _merge base_ between `master` and `staging` to avoid too many local rebuilds.
```
