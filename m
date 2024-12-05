From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Thu, 05 Dec 2024 20:20:01 +0000
Message-ID: <361563.rc1872018828@nixpkgs.nixlore.dev>
In-Reply-To: <361563.patch.abd7695ad57b@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.patch.abd7695ad57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1872018828
X-GitHub-Login: gepbird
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

Same thing with this package too.

Also the same change is being done in https://github.com/NixOS/nixpkgs/pull/361658
