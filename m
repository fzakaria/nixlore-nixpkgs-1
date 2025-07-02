From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 12:47:13 +0000
Message-ID: <421104.rc2179965976@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2179965976
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -1,148 +1,154 @@
> [...]
> +   We'll assume the base branch `master` here.
>  
>     ```bash
>     # Make sure you have the latest changes from upstream Nixpkgs
>     git fetch upstream
>  
> -   # Create and switch to a new branch based off the master branch in Nixpkgs
> +   # Create and switch to a new branch based on the base branch in Nixpkgs

```suggestion
   # Create and switch to a new branch, based on the base branch in Nixpkgs
```
