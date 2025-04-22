From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 21:22:45 +0000
Message-ID: <400934.rc2054904586@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2054867150@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2054867150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2054904586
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

@SigmaSquadron No that's intentional. The idea is that one should be able to judge each commit separately, decide whether it's independent and understandable by itself, and _only_ if it clearly isn't, request it to be split. Once split, each of the split commits need to satisfy this condition by themselves too of course.

With the given suggestion however, commits can't be judged separately, and whether to split seems to instead depend on the _outcome_ of the split, which is somewhat self-referential and kind of implying that authors are expected to split commits if possible, which is what I'm trying to avoid.
