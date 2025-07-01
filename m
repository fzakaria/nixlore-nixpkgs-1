From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 11:40:26 +0000
Message-ID: <421104.rc2177374119@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2177374119
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -521,29 +521,29 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
>  ### Writing good commit messages
>  [writing-good-commit-messages]: #writing-good-commit-messages
>  
> -In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand *why* a change was made.
> -While this information usually can be found by digging code, mailing list/Discourse archives, pull request discussions or upstream changes, it may require a lot of work.
> +It's important to include relevant information into the *commit message* so others can later understand *why* a change was made.
> +While this potentially can be found out by digging code, pull request discussions or upstream changes, it often requires a lot of work.

"it often requires" could be clearer. How about

> doing so often requires

Also "digging code" feels grammatically awkward. Usually it'd be "digging into code", however if the goal is to be less verbose we could just say "reading code".

How about replacing "found out" by "understood"? I think that conveys the intent.

> While this can often be understood by reading code, PR discussion, or upstream changes, doing so often requires lots of work.

This still feels a bit awkward though. The idea we're trying to convey is that a few minutes spent writing a helpful commit message can save someone _several_ minutes (or worse) investigating.
