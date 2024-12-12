From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove uneccessary uses of dotnetCorePackages.combinePackages
Date: Thu, 12 Dec 2024 15:33:11 +0000
Message-ID: <362431.rc1882384595@nixpkgs.nixlore.dev>
In-Reply-To: <362431.rc1874335541@nixpkgs.nixlore.dev>
References: <362431@nixpkgs.nixlore.dev> <362431.rc1874335541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362431#discussion_r1882384595
X-GitHub-Login: corngood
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

removed after rebase
