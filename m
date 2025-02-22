From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmlive: 5.5.4 -> 5.5.7-unstable-2025-01-25
Date: Sat, 22 Feb 2025 16:17:10 +0000
Message-ID: <383748.rc1966547988@nixpkgs.nixlore.dev>
In-Reply-To: <383748.rc1966489329@nixpkgs.nixlore.dev>
References: <383748@nixpkgs.nixlore.dev> <383748.rc1966489329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383748#discussion_r1966547988
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
> @@ -10,21 +10,19 @@
>    nodejs,
>  }:
>  
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage {
>    pname = "dmlive";
> -  version = "5.5.4";
> +  version = "5.5.4-unstable-2025-01-25";

The dmlive repo does not contain tags, so not really.
