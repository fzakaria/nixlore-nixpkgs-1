From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Tue, 13 May 2025 18:46:33 +0000
Message-ID: <405282.rc2087435276@nixpkgs.nixlore.dev>
In-Reply-To: <405282.patch.70619b3b2988@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev> <405282.patch.70619b3b2988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#discussion_r2087435276
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -70,6 +70,11 @@ let
>        // {
>          inherit callPackage fetchNupkg buildDotnetSdk;
>  
> +        generateBuildDotnetInputScript = writeScript "generate-build-dotnet-input.sh" (

Seems good, however (I'm sorry for doing bikeshedding), I'd go with the name `dotnet-buildsdk-input` (in the same vein as the `nix-prefetch-*` packages).

Nothing specially against this name though, up to you 😄
