From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove uneccessary uses of dotnetCorePackages.combinePackages
Date: Sat, 07 Dec 2024 05:57:38 +0000
Message-ID: <362431.rc1874335541@nixpkgs.nixlore.dev>
In-Reply-To: <362431@nixpkgs.nixlore.dev>
References: <362431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362431#discussion_r1874335541
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garnet/package.nix b/pkgs/by-name/ga/garnet/package.nix
> @@ -20,12 +20,7 @@ buildDotnetModule rec {
> [...]
>  
> -  dotnet-sdk =
> -    with dotnetCorePackages;
> -    combinePackages [
> -      sdk_6_0
> -      sdk_8_0
> -    ];
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;

Already applied in https://github.com/NixOS/nixpkgs/commit/b810247f0aa89db4e75852c2074d98c40ef56c6b
