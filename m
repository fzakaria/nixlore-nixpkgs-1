From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14-20241116 -> 14.2.1.20250322
Date: Mon, 31 Mar 2025 13:48:20 +0000
Message-ID: <393857.rc2021082533@nixpkgs.nixlore.dev>
In-Reply-To: <393857.patch.7ee958a27041@nixpkgs.nixlore.dev>
References: <393857@nixpkgs.nixlore.dev> <393857.patch.7ee958a27041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393857#discussion_r2021082533
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/versions.nix b/pkgs/development/compilers/gcc/versions.nix
> @@ -14,7 +14,9 @@ let
>    srcHashForVersion =
>      version:
>      {
> -      "14-20241116" = "sha256-aXSkle8Mzj/Q15cHOu0D9Os2PWQwMIboUZULhnsRSUo=";
> +      # 3 digits: releases (14.2.0)
> +      # 4 digits: snapshots (14.2.1.20250322

typo: 
```suggestion
      # 4 digits: snapshots (14.2.1.20250322)
```
