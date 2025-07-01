From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 10:01:35 +0000
Message-ID: <421104.rc2177087684@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2177087684
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -1,46 +1,48 @@
> [...]
>  
> -2. Create and switch to a new Git branch, ideally such that:
> -   - The name of the branch hints at the change you'd like to implement, e.g. `update-hello`.
> -   - The base of the branch includes the most recent changes on the base branch from step 1, we'll assume `master` here.
> +2. Create a new Git branch, ideally such that:
> +   - The name of the branch hints at your change, e.g. `update-hello`.
> +   - The branch contains the most recent base branch.
> +     We'll assume `master` here.

Separating this into its own sentence highlights that it was never _really_ that related to this bullet point. Rather, it relates to the examples going forward.
