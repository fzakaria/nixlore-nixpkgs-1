From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: module tweaks and added module test
Date: Tue, 03 Jun 2025 23:18:29 +0000
Message-ID: <412414.rc2125101368@nixpkgs.nixlore.dev>
In-Reply-To: <412414.patch.36108e91af04@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev> <412414.patch.36108e91af04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414#discussion_r2125101368
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
> @@ -30,30 +12,35 @@ in
> [...]
> +        visible = false;
> +      };
> +
> +      environmentFiles = lib.mkOption {
> +        type = with lib.types; listOf path;
>          description = ''
> -          An optional path to an environment file that will be used in the web and workers
> +          An optional path to environment files that will be used in the web and workers

s/An optional path/A list of paths/
