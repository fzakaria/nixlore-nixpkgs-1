From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Sun, 08 Jun 2025 11:38:05 +0000
Message-ID: <308395.rc2134646874@nixpkgs.nixlore.dev>
In-Reply-To: <308395.patch.7b5cc0fc8292@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.patch.7b5cc0fc8292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2134646874
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -2,196 +2,439 @@
> [...]
> +          ];
> +          hash = "sha256-vQ8HZqwICB3CUGQW8NwEWGVA3anUbCOdj3BEV3lLLpk=";
> +        };
> +        "pak128.german" = {
> +          url = "https://pak128-german.de/PAK128.german_2.3_beta.zip";
> +          prefix = "/PAK128.german";
> +          hash = "sha256-anWImSrS5ayjYzqVV7MY2VZ4dD/jLkhaavcZaufre+k=";
> +        };

Apparently version `2.3` has a bug where the scenarios of the German map don't load right, update to:
`https://www.pak128-german.de/PAK128.german_2.4_beta.zip`
