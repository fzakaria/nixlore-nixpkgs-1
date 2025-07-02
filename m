From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 12:27:39 +0000
Message-ID: <421104.rc2179925901@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2179925901
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +642,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
>  Don't worry about it.
> -If there is a build failure however and it happened due to a package related to your change, you need to investigate it of course.
> -If ofBorg reveals the build to be broken on some platform and you don't have access to that platform, you should set your package's `meta.broken` accordingly.
> +However, if there is a build failure and it was caused by your change, you need to investigate it.
> +If ofborg reveals the build to be broken on a platform that you don't have access to, you should set your package's `meta.broken` accordingly.
>  
> -When in any doubt, please ask via a comment in your PR or through one of the help channels.
> +When in any doubt, please ask via comment or through one of the help channels.

"via comment" is grammatically awkward.

It should either be "via comments", "via a comment", or "via a PR comment".

The old wording "via a comment in your PR" is also fine; although I'd replace "in" with "on", personally.
