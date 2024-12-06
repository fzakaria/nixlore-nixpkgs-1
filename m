From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove uneccessary uses of dotnetCorePackages.combinePackages
Date: Fri, 06 Dec 2024 20:48:20 +0000
Message-ID: <362431.rc1873972417@nixpkgs.nixlore.dev>
In-Reply-To: <362431@nixpkgs.nixlore.dev>
References: <362431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362431#discussion_r1873972417
X-GitHub-Login: Atemu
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

To my knowledge this is necessary but will be fixed with the next update. Please just keep this for now.
