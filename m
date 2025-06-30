From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Mon, 30 Jun 2025 00:46:57 +0000
Message-ID: <421104.rc2174031605@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2174031605
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -236,38 +242,38 @@ git push origin feature --force-with-lease
> [...]
> -> Do not use the `nixos-YY.MM` branch, that is a branch pointing to the tested release channel commit
> +> Do not use the `nixos-YY.MM` branch, which is pointing to the tested release channel commit.
> 
> -- Instead of manually making and committing the changes, use [`git cherry-pick -x`](https://git-scm.com/docs/git-cherry-pick) for each commit from the pull request you'd like to backport.
> -  Either `git cherry-pick -x <commit>` when the reason for the backport is obvious (such as minor versions, fixes, etc.), otherwise use `git cherry-pick -xe <commit>` to add a reason for the backport to the commit message.
> -  Here is [an example](https://github.com/nixos/nixpkgs/commit/5688c39af5a6c5f3d646343443683da880eaefb8) of this.
> +- Instead of manually making and committing the changes, use [`git cherry-pick -x`](https://git-scm.com/docs/git-cherry-pick) for each commit.
> +  Either `git cherry-pick -x <commit>` when the reason is obvious (such as minor versions, fixes, etc.), otherwise use `git cherry-pick -xe <commit>` to add a reason for the backport.

```suggestion
  Either `git cherry-pick -x <commit>` when the backport reason is obvious (e.i. minor version bumps, fixes, etc.), or use `git cherry-pick -xe <commit>` to add additional backport motivation.
```
