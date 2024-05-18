From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Sat, 18 May 2024 01:43:25 +0000
Message-ID: <312338.rc1605647888@nixpkgs.nixlore.dev>
In-Reply-To: <312338.rc1605620848@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev> <312338.rc1605620848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#discussion_r1605647888
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  picom,
> +  lib,
> +  fetchFromGitHub,
> +  pcre
> +}:
> +picom.overrideAttrs (
> +  finalAttrs: previousAttrs: {

https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-overrideAttrs
> If only a one-argument function is written, the argument has the meaning of `previousAttrs`.

For example, `webcord-vencord` uses just one arg:
https://github.com/NixOS/nixpkgs/blob/6117d3d5c9793c3d78884b80b2915a8ca2db2fdc/pkgs/by-name/we/webcord-vencord/package.nix#L9
