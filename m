From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rename and improve luanti/minetest module
Date: Mon, 21 Apr 2025 09:55:21 +0000
Message-ID: <400372.rc2052208682@nixpkgs.nixlore.dev>
In-Reply-To: <400372.patch.cb9c5f6e89a1@nixpkgs.nixlore.dev>
References: <400372@nixpkgs.nixlore.dev> <400372.patch.cb9c5f6e89a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400372#discussion_r2052208682
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "BUILD_CLIENT" buildClient)
>      (lib.cmakeBool "BUILD_SERVER" buildServer)
>      (lib.cmakeBool "BUILD_UNITTESTS" (finalAttrs.finalPackage.doCheck or false))
> -    (lib.cmakeBool "ENABLE_PROMETHEUS" buildServer)
> +    (lib.cmakeBool "ENABLE_PROMETHEUS" false)

Let's use a parameter for this so users can easily enable it again
