From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 20 Mar 2025 17:20:08 +0000
Message-ID: <385040.rc2006118611@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc2006074803@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc2006074803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2006118611
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -707,7 +815,13 @@ in
>  
>        phpfpm.pools.${pool} =
>          let
> -          socketOwner = if (cfg.nginx != null) then config.services.nginx.user else cfg.user;
> +          socketOwner =

Sure.
