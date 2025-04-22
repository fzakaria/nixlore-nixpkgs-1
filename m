From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 21:50:32 +0000
Message-ID: <400934.rc2054937558@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2054867150@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2054867150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2054937558
X-GitHub-Login: infinisil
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

Oh yes I think you're on point with that. I pushed [an update](https://github.com/NixOS/nixpkgs/compare/160a36a28884d5d84cd3708835934fd45fcab6ed..90a5b883645b9b8d0cfe436f28e88d0a999708b4) to address that. It notably becomes just

- Commits should be independent and understandable by themselves.
- Later commits that undo changes from earlier commits should be combined.

The note from this PR is arguably the most important addition then.
