From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 11:52:04 +0000
Message-ID: <413207.rc2120920985@nixpkgs.nixlore.dev>
In-Reply-To: <413207.rc2120892052@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev> <413207.rc2120892052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#discussion_r2120920985
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unibear/package.nix b/pkgs/by-name/un/unibear/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  nix-update-script,
> +}:
> +let
> +  os-arch =

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/nd/ndi

This package uses an external json file for a version, but you could retrofit it to use different os, or as @JuliusFreudenberger mentioned have both of them in the let binding
