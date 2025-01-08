From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: cleaning
Date: Wed, 08 Jan 2025 11:46:45 +0000
Message-ID: <372053.rc1907058970@nixpkgs.nixlore.dev>
In-Reply-To: <372053.patch.df41b4a90489@nixpkgs.nixlore.dev>
References: <372053@nixpkgs.nixlore.dev> <372053.patch.df41b4a90489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372053#discussion_r1907058970
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
> @@ -1,23 +1,30 @@
>  {
>    lib,
>    stdenv,
> +  appName,

`appName` is also a special config for this package(not import from args of callPackage), maybe it should be put with `CMAKE_BUILD_TYPE`
