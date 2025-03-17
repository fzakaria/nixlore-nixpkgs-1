From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengamepadui: 0.35.8 -> 0.37.0
Date: Mon, 17 Mar 2025 19:52:36 +0000
Message-ID: <390277.rc1999511674@nixpkgs.nixlore.dev>
In-Reply-To: <390277.patch.49cc30a71e00@nixpkgs.nixlore.dev>
References: <390277@nixpkgs.nixlore.dev> <390277.patch.49cc30a71e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390277#discussion_r1999511674
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -24,21 +24,21 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "opengamepadui";
> -  version = "0.35.8";
> +  version = "0.37.0";

Version 0.37.0 requires Godot 4.4
