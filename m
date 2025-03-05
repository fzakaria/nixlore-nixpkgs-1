From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdevelop: init at 5.5.224
Date: Wed, 05 Mar 2025 02:35:04 +0000
Message-ID: <386320.rc1980587286@nixpkgs.nixlore.dev>
In-Reply-To: <386320.rc1980576159@nixpkgs.nixlore.dev>
References: <386320@nixpkgs.nixlore.dev> <386320.rc1980576159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386320#discussion_r1980587286
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  appimageTools,
> +}:
> +let
> +  version = "5.5.224";
> +  pname = "gdevelop";
> +  name = "gdevelop";

Changed.
