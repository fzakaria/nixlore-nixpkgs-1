From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ps3-disc-dumper: 3.2.3 -> 4.2.5, .NET 6 -> 9
Date: Tue, 10 Dec 2024 18:07:06 +0000
Message-ID: <361506.rc1878583850@nixpkgs.nixlore.dev>
In-Reply-To: <361506.patch.c5caab6aed24@nixpkgs.nixlore.dev>
References: <361506@nixpkgs.nixlore.dev> <361506.patch.c5caab6aed24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361506#discussion_r1878583850
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
> @@ -1,26 +1,27 @@
> [...]
> +    hash = "sha256-ax2Q1VodzktXSdZBvO1fys+xigk/jzbMWHxqoLIKE7w=";
>    };
>  
> -  selfContainedBuild = true;
> -
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> -  projectFile = "UI.Console/UI.Console.csproj";
> +  dotnet-sdk = dotnetCorePackages.sdk_9_0;

Don't you need to set `dotnet-runtime` to 9.0 as well?
