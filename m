From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: expose finalPackage
Date: Fri, 07 Feb 2025 17:13:35 +0000
Message-ID: <376818.rc1946884957@nixpkgs.nixlore.dev>
In-Reply-To: <376818.rc1942681790@nixpkgs.nixlore.dev>
References: <376818@nixpkgs.nixlore.dev> <376818.rc1942681790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376818#discussion_r1946884957
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -305,6 +305,14 @@ in {
>        example = "php82";
>      };
>  
> +    packageWithApps = mkOption {
> +      type = types.path;
> +      readOnly = true;
> +      description = ''

I mean, the module is effectively setting a default, but I think the description is also sufficient :shrug:
