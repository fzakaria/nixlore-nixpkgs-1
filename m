From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk_8: 8.0.101 -> 8.0.201, dotnet-sdk_7: 7.0.405 -> 7.0.406, dotnet-sdk: 6.0.418 -> 6.0.419
Date: Wed, 21 Feb 2024 03:44:54 +0000
Message-ID: <289808.rc1496859069@nixpkgs.nixlore.dev>
In-Reply-To: <289808.rc1496855569@nixpkgs.nixlore.dev>
References: <289808@nixpkgs.nixlore.dev> <289808.rc1496855569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289808#discussion_r1496859069
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -252,7 +252,8 @@ sdk_packages () {
>        "Microsoft.NETCore.App.Crossgen2.linux-arm64" \
>        "Microsoft.NETCore.App.Crossgen2.linux-x64" \
>        "Microsoft.NETCore.App.Crossgen2.osx-x64" \
> -      "Microsoft.NETCore.App.Crossgen2.osx-arm64"
> +      "Microsoft.NETCore.App.Crossgen2.osx-arm64" \
> +      "Microsoft.NET.ILLink.Tasks"

Error handling is currently a bit broken, so I'm not sure what will actually happen.

This is my attempt to fix the error handling: https://github.com/NixOS/nixpkgs/pull/190129/commits/6d9273e352bb0936db32784a292aa4201d335e4c
