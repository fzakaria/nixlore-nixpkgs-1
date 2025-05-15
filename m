From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Thu, 15 May 2025 10:11:39 +0000
Message-ID: <405282.rc2090820274@nixpkgs.nixlore.dev>
In-Reply-To: <405282.rc2089826779@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev> <405282.rc2089826779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#discussion_r2090820274
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -70,6 +70,11 @@ let
>        // {
>          inherit callPackage fetchNupkg buildDotnetSdk;
>  
> +        dotnet-buildsdk-input = writeScript "dotnet-buildsdk-input.sh" (

done
