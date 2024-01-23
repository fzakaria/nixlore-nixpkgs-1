From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 1.29.0 -> 1.31.0
Date: Tue, 23 Jan 2024 09:13:52 +0000
Message-ID: <282456.rc1462953954@nixpkgs.nixlore.dev>
In-Reply-To: <282456.patch.d2095d1d6744@nixpkgs.nixlore.dev>
References: <282456@nixpkgs.nixlore.dev> <282456.patch.d2095d1d6744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282456#discussion_r1462953954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,63 +1,114 @@
> [...]
> +, freetype
> +, pngcrush
> +, advancecomp
> +, tileMode ? false
> +, enableSound ? tileMode
> +, buildPackages
> +  # MacOS / Darwin builds
>  , darwin ? null

```suggestion
, darwin
```
That is never null even on Linux
