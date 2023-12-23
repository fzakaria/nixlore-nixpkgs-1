From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] obs-studio: 29.1.3 -> 30.0.2
Date: Sat, 23 Dec 2023 00:17:10 +0000
Message-ID: <275544.rc1435405477@nixpkgs.nixlore.dev>
In-Reply-To: <275544.rc1433691768@nixpkgs.nixlore.dev>
References: <275544@nixpkgs.nixlore.dev> <275544.rc1433691768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275544#discussion_r1435405477
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15960,6 +15960,15 @@
> [...]
> +    name = "Leo Liu";
> +    email = "467195537@qq.com";
> +    github = "running-grass";
> +    githubId = 17241154;
> +    keys = [{
> +      fingerprint = "5156 0FAB FF32 83EC BC8C  EA13 9344 3660 9397 0138";
> +    }];
> +  };

How'd that even get here? Looks like this is from a commit from https://github.com/NixOS/nixpkgs/pull/269098. I'll just drop it from this PR.
