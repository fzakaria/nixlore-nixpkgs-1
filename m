From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.9.0+463 -> 2023.12.1+402
Date: Tue, 05 Mar 2024 22:24:04 +0000
Message-ID: <289393.rc1513571567@nixpkgs.nixlore.dev>
In-Reply-To: <289393.rc1513488188@nixpkgs.nixlore.dev>
References: <289393@nixpkgs.nixlore.dev> <289393.rc1513488188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289393#discussion_r1513571567
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -43,15 +43,15 @@ let
> [...]
>    "${RSTUDIO_VERSION_MAJOR}.${RSTUDIO_VERSION_MINOR}.${RSTUDIO_VERSION_PATCH}${RSTUDIO_VERSION_SUFFIX}";
>    RSTUDIO_VERSION_MAJOR  = "2023";
> -  RSTUDIO_VERSION_MINOR  = "09";
> -  RSTUDIO_VERSION_PATCH  = "0";
> -  RSTUDIO_VERSION_SUFFIX = "+463";
> +  RSTUDIO_VERSION_MINOR  = "12";
> +  RSTUDIO_VERSION_PATCH  = "1";
> +  RSTUDIO_VERSION_SUFFIX = "+402";

This is so neat! I just discovered lib.versions last week. Thanks!
