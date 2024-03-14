From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] go_1_20: remove; unpin depending packages, fix or mark broken
Date: Thu, 14 Mar 2024 09:30:53 +0000
Message-ID: <295077.rc1524527978@nixpkgs.nixlore.dev>
In-Reply-To: <295077.patch.2b7586ec7c1f@nixpkgs.nixlore.dev>
References: <295077@nixpkgs.nixlore.dev> <295077.patch.2b7586ec7c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295077#discussion_r1524527978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/v2ray-geoip/default.nix b/pkgs/data/misc/v2ray-geoip/default.nix
> @@ -8,17 +9,24 @@
>  }:
>  
>  let
> -  generator = pkgsBuildBuild.buildGo120Module {
> +  generator = pkgsBuildBuild.buildGoModule rec {
>      pname = "v2ray-geoip";
> -    version = "unstable-2023-10-11";
> +    version = "202403070031";

Or we just update to https://github.com/v2fly/geoip/releases/tag/202403140037
