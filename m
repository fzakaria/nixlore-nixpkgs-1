From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Fri, 06 Jun 2025 22:47:59 +0000
Message-ID: <308395.rc2133010619@nixpkgs.nixlore.dev>
In-Reply-To: <308395.rc2132762287@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.rc2132762287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2133010619
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -2,196 +2,439 @@
> [...]
> +          inspect ? false,
> +        }:
> +        mkPak {
> +          inherit pakName prefix inspect;
> +          src = fetcher { inherit url hash; };
> +        }
> +      )
> +      {

probably.
