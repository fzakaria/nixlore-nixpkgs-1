From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Mon, 07 Jul 2025 03:03:46 +0000
Message-ID: <422793.rc2188874727@nixpkgs.nixlore.dev>
In-Reply-To: <422793.rc2188530690@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev> <422793.rc2188530690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#discussion_r2188874727
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -524,6 +524,12 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
>    - [Commit conventions](./nixos/README.md#commit-conventions) for changes to `nixos`.
>    - [Commit conventions](./doc/README.md#commit-conventions) for changes to `doc`, the Nixpkgs manual.
>  
> +- When reverting a commit, use the generated summary line `Revert "..."` and `Reapply "..."`.
> +  For repeated reverts and reapply commits, the summary line it may be simplified if it gets too complex.
> +  Include an explanation for why the revert is needed in the commit message body.
> +  If there are any additional fixes, put the fixes in separate commits.
> +  The revert commit should only revert the original change.

I'm not sure how to word this without making this an entire section on a honestly rarely used workflow.

I can change this whole bullet point to just "`Revert "..."` and `Reapply "..."` is permitted", and leave the rest to maintainer judgement, but I don't think we really *need* that fast given that reverts are relatively rare.
