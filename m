From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: patch to fix openssl error
Date: Sat, 07 Dec 2024 14:26:13 +0000
Message-ID: <362601.rc1874496244@nixpkgs.nixlore.dev>
In-Reply-To: <362601.rc1874240831@nixpkgs.nixlore.dev>
References: <362601@nixpkgs.nixlore.dev> <362601.rc1874240831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362601#discussion_r1874496244
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
> @@ -17,7 +18,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "onedrive";
> -  version = "2.5.3";
> +  version = "2.5.3-1";

Apologies. Does the version not need to be incremented somehow to ensure that people who already have 2.5.3 installed receive the patch? Or does nixpkgs handle that itself?
