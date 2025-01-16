From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-geoip: 202403140037 -> 202501160051
Date: Thu, 16 Jan 2025 14:55:51 +0000
Message-ID: <374118.rc1918706775@nixpkgs.nixlore.dev>
In-Reply-To: <374118.patch.f1d2f766844c@nixpkgs.nixlore.dev>
References: <374118@nixpkgs.nixlore.dev> <374118.patch.f1d2f766844c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374118#discussion_r1918706775
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v2/v2ray-geoip/package.nix b/pkgs/by-name/v2/v2ray-geoip/package.nix
> @@ -37,9 +38,11 @@ let
>      };
>    };
>  in
> +
>  stdenvNoCC.mkDerivation {
>    inherit (generator) pname src;
>    inherit (dbip-country-lite) version;
> +  inherit generator;

`generator` is already in `passthru`.
