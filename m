From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpv: 0.36.0 -> 0.37.0
Date: Tue, 06 Feb 2024 11:25:09 +0000
Message-ID: <270691.rc1479620250@nixpkgs.nixlore.dev>
In-Reply-To: <270691.rc1479397474@nixpkgs.nixlore.dev>
References: <270691@nixpkgs.nixlore.dev> <270691.rc1479397474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270691#discussion_r1479620250
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -99,36 +100,33 @@ let
>      else stdenv;
>  in stdenv'.mkDerivation (finalAttrs: {
>    pname = "mpv";
> -  version = "0.36.0";
> +  version = "0.37.0";
>  
> -  outputs = [ "out" "dev" "man" ];
> +  outputs = [ "out" "doc" "man" ];

How?
