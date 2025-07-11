From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Fri, 11 Jul 2025 14:50:38 +0000
Message-ID: <421104.rc2200927566@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2200927566
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +640,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> -ofBorg builds can often get stuck, particularly in PRs targeting `staging` and in builders for the Darwin platform.
> +ofborg builds can often get stuck, particularly in PRs targeting `staging` and in builders for the Darwin platform.
>  Reviewers will know how to handle them or when to ignore them.
>  Don't worry about it.
> -If there is a build failure however and it happened due to a package related to your change, you need to investigate it of course.
> -If ofBorg reveals the build to be broken on some platform and you don't have access to that platform, you should set your package's `meta.broken` accordingly.
> +However, if there is a build failure and it was caused by your change, you need to investigate it.
> +If ofborg reveals the build to be broken on a platform that you don't have access to, you should set your package's `meta.broken` accordingly.

```suggestion
If ofborg reveals the build to be broken on a platform that you don't have access to, consider setting your package's `meta.broken`, `meta.badPlatforms` or maybe even `meta.platforms` accordingly.
```
