From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 09:59:37 +0000
Message-ID: <421104.rc2177083900@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2177083900
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -1,46 +1,48 @@
> [...]
> +0. Set up a local version of Nixpkgs to work with:
> +   1. [Fork](https://docs.github.com/en/get-started/quickstart/fork-a-repo#forking-a-repository) the [Nixpkgs repository](https://github.com/nixos/nixpkgs).
>     1. [Clone the forked repository](https://docs.github.com/en/get-started/quickstart/fork-a-repo#cloning-your-forked-repository) into a local `nixpkgs` directory.
>     1. [Configure the upstream Nixpkgs repository](https://docs.github.com/en/get-started/quickstart/fork-a-repo#configuring-git-to-sync-your-fork-with-the-upstream-repository).
>  
> -1. Figure out the branch that should be used for this change by going through [this section][branch].
> -   If in doubt use `master`, that's where most changes should go.
> +1. Figure out the **base branch** for this change in [this section][branch].

Is "base" branch jargon? If this is the first time the term is used in this document, perhaps we should link to a glossary, guide, or some other place that explains basic PR-related terminology?

I'm also wondering if this sentence is a little _too_ direct and doesn't convey enough context; e.g. "figure out" feels a little vague and "in" is less clear than the previous "by going through".

Perhaps we could say something like:

> Select the appropriate **base branch** for the change, as [described here](#).

or

> as [outlined here](#).

?
