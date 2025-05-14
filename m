From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Wed, 14 May 2025 07:30:39 +0000
Message-ID: <405282.rc2088262860@nixpkgs.nixlore.dev>
In-Reply-To: <405282.rc2087435276@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev> <405282.rc2087435276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#discussion_r2088262860
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -70,6 +70,11 @@ let
>        // {
>          inherit callPackage fetchNupkg buildDotnetSdk;
>  
> +        generateBuildDotnetInputScript = writeScript "generate-build-dotnet-input.sh" (

well, I wasn't a fan of that name either but didn't have any better ideas 😅 changed to your suggestion
