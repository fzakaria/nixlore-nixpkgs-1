From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Wed, 23 Apr 2025 07:30:33 +0000
Message-ID: <400934.rc2055428376@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2055293622@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2055293622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2055428376
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> 
> -- If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
> -  See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
> +- Later commits that undo changes from earlier commits should be combined.
> 
> -- For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
> +  For example:
> +  - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.

Thank you for the feedback, as I mentioned in my comment, it was a nit. If it was me, I would have removed it (I assume that contributors needs to know how to use their VCS), but if it stays there, I'm totally fine with it too after reading your comments.
