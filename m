From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: add darwin support
Date: Mon, 19 May 2025 08:02:50 +0000
Message-ID: <402861.rc2095097415@nixpkgs.nixlore.dev>
In-Reply-To: <402861.patch.054554bad7ec@nixpkgs.nixlore.dev>
References: <402861@nixpkgs.nixlore.dev> <402861.patch.054554bad7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402861#discussion_r2095097415
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
> @@ -49,7 +49,7 @@ rustPlatform.buildRustPackage rec {
>      inherit hash;
>    };
>  
> -  KANIDM_BUILD_PROFILE = "release_nixos_${arch}";
> +  KANIDM_BUILD_PROFILE = "release_nixpgs_${arch}";

nixpKgs
