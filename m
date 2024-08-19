From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Mon, 19 Aug 2024 11:08:24 +0000
Message-ID: <332752.rc1721621045@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1716030003@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1716030003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1721621045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -13,6 +13,10 @@
>  
>    : List of file extensions to compress. Example: `["txt" "svg" "xml"]`.
>  
> +  `extraFindOperands` (String)
> +
> +  : Exclude pattern. Example: `-not -iregex ".*(\/apps\/.*\/l10n\/).*"`

Not going to link wikipedia here, that won't help people.
We don't have a dedicated man page site, so people would need to guess what actually works with our find.
