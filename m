From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 21:16:28 +0000
Message-ID: <400934.rc2054892635@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2054867150@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2054867150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2054892635
X-GitHub-Login: jfly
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

Just to push on this a little bit: is [a "maintainers: add ..." commit like this](https://github.com/nixOS/nixpkgs/commit/52af2b5f5ff535b9c0323daac7ab4719b2a4dd9f) really "understandable by itself"? It sort of feels like adding dead code to me.
