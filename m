From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Sun, 15 Dec 2024 01:42:09 +0000
Message-ID: <364325.rc1885453369@nixpkgs.nixlore.dev>
In-Reply-To: <364325.rc1885429177@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.rc1885429177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1885453369
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
> @@ -1,33 +1,46 @@
> [...]
> -  nugetDeps = ./nuget-deps.nix;
> +  nugetDeps = ./deps.nix;
>  
>    dotnetInstallFlags = [
>      "-p:PublishSingleFile=false"
>    ];
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;

Great to know! I'll keep that in mind for C# packages from now on.
