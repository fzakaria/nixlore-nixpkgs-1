From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Thu, 05 Dec 2024 20:20:27 +0000
Message-ID: <361563.rc1872019262@nixpkgs.nixlore.dev>
In-Reply-To: <361563.patch.abd7695ad57b@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.patch.abd7695ad57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1872019262
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
> @@ -20,10 +20,7 @@ buildDotnetModule rec {
>      fetchSubmodules = true; # It vendors BSIPA-Linux
>    };
>  
> -  dotnet-sdk = with dotnetCorePackages; combinePackages [
> -    sdk_7_0
> -    sdk_6_0
> -  ];
> +  dotnet-sdk = dotnetCorePackages.sdk_7_0;

Same, and https://github.com/NixOS/nixpkgs/pull/339370 will cause a merge conflict
