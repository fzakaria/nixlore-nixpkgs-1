From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 21:38:38 +0000
Message-ID: <400934.rc2054923594@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2054867150@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2054867150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2054923594
X-GitHub-Login: emilazy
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

I think the wording problem is rather that “you should *only* ask someone to split a commit if …” is very different from “a commit should *only* be split if …”. The latter sounds like it’s forbidding making particularly atomic and tidy commits, rather than only forbidding *demanding* people do that when it’s not an egregious case. (As I said on Matrix, while I’d never expect a contributor to produce a commit history like https://github.com/NixOS/nixpkgs/pull/339702/commits, I think it is better for review and bisection than if I had squashed it down into fewer commits, so I’d be sad to add a guideline that could be used to justify nitpicking it.)
