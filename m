From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver: add luaPackages.psl
Date: Fri, 19 Apr 2024 09:07:27 +0000
Message-ID: <305154.rc1572070717@nixpkgs.nixlore.dev>
In-Reply-To: <305154.rc1572064706@nixpkgs.nixlore.dev>
References: <305154@nixpkgs.nixlore.dev> <305154.rc1572064706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305154#discussion_r1572070717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -585,6 +586,15 @@ in
>      };
>    });
>  
> +  psl = prev.psl.overrideAttrs (drv: {
> +    buildInputs = drv.buildInputs or [ ] ++ [ libpsl ];
> +
> +    luarocksConfig.variables = {

👍🏼 changed
