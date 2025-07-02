From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 12:21:58 +0000
Message-ID: <421104.rc2179914059@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2179914059
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +642,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> -- Provide smoke tests that the committer can run without much research or setup.
> +- Provide smoke tests that can be run without much research or setup.
>  
>    Committers usually don't have the time or interest to learn how your component works and how they could test its functionality.
> -  If you can provide a quick guide on how to use the component in a meaningful way or a ready-made command that demonstrates that the component works as expected, the committer can easily convince themselves that your change is good.
> -  If it can be automated, you could even turn this smoke test into an automated NixOS test which reviewers could simply run via Nix.
> +  Try to provide a quick guide on how to use it in a meaningful way or a ready-made command that demonstrates that it works as expected.
> +  This will easily convince the committer that your change is good.

I don't think we should speak on behalf of committers; we don't know how easy an individual committer is to convince and we don't know how convincing the specific command the author provides will be.

The old wording says the committer _can_ convince _themselves_:

> If you can provide a quick guide [or a] command[,] the committer can easily convince themselves that your change is good.


How about:

```suggestion
  The committer can use this to convince themselves your change is good.
```
