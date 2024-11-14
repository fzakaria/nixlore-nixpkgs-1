From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Thu, 14 Nov 2024 14:45:57 +0000
Message-ID: <350065.rc1842349580@nixpkgs.nixlore.dev>
In-Reply-To: <350065@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r1842349580
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -355,6 +355,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      shoko = 328;

Please don't do that and just let it auto-allocate a UID from the regular pool (`isSystemUser=true` and no uid in actual user)
