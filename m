From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 11:34:25 +0000
Message-ID: <421104.rc2177356460@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2177356460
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

s/into/in/

Should we specify "commit message _body_"?
