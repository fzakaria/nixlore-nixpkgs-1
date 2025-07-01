From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 10:14:50 +0000
Message-ID: <421104.rc2177115595@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2177115595
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -50,99 +52,102 @@ This section describes in some detail how changes can be made and proposed with
> [...]
> +     With a rewritten history you need to force-push the commits:
>       ```
>       git push --force-with-lease
>       ```
>  
> -   - In case of merge conflicts you will also have to [rebase the branch](https://git-scm.com/book/en/v2/Git-Branching-Rebasing) on top of current `master`.
> -     Sometimes this can be done [on GitHub directly](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/keeping-your-pull-request-in-sync-with-the-base-branch#updating-your-pull-request-branch), but if not you will have to rebase locally using
> +   - In case of merge conflicts, you will have to [rebase the branch](https://git-scm.com/book/en/v2/Git-Branching-Rebasing) on top of the current **base branch**.

Is "onto" clearer than "on top of"?

Can we clarify "In case of" to "If there are"?

> If there are merge conflicts, you will need to rebase the branch onto the **base branch**.

Ideally, we'd find a way to hint that "the base branch" should also be updated (via `git fetch`) as I don't think that's clear from the previous/current/suggested wording. That said, it is demonstrated explicitly in the example below.
