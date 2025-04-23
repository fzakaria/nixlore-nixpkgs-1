From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Wed, 23 Apr 2025 17:35:51 +0000
Message-ID: <400934.rc2056576649@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2055743783@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2055743783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2056576649
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> -- For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
> +  For example:
> +  - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
> +    See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
> +
> +> [!Note]
> +> Reviewers should _not_ ask commit authors to make changes to the commit history unless it _clearly_ violates a written guideline.
> +> Notably there is a wide range of acceptable options for the commit history, ranging from many small independent commits to larger commits that are still independent and understandable by themselves.

> IMHO, we have a reviewer bottleneck, not a contribution bottleneck.

Contributors should ideally split up commits to make reviewers' lives easier, yes. However, _reviewers_ should not feel like they have to spend _their_ time being picky about commit squashing, which seems like the point of this paragraph to me – not just empowering contributors to push back if they're needlessly told to combine their commits differently, but also empowering reviewers to not care about it.

> This note as-is will probably lead to fewer comments along the lines of "please split things up" from non-committer reviewers. This is actively bad,

You are saying that reviewers have no time, but them complaining about reviewers being told to spend less time telling contributors to resquash their commits?
