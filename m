From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: bump dotnet version 7 -> 8
Date: Sat, 23 Nov 2024 19:05:23 +0000
Message-ID: <340611.rc1855251432@nixpkgs.nixlore.dev>
In-Reply-To: <340611.rc1823766836@nixpkgs.nixlore.dev>
References: <340611@nixpkgs.nixlore.dev> <340611.rc1823766836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340611#discussion_r1855251432
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
> @@ -37,11 +37,11 @@ buildDotnetModule rec {
> [...]
> 
> -  # net7.0 replacement needed until upstream bumps to dotnet 7
> +  # net8.0 replacement needed until upstream bumps to dotnet 8
>    postPatch = ''
>      substituteInPlace OpenUtau/OpenUtau.csproj OpenUtau.Test/OpenUtau.Test.csproj --replace \
>        '<TargetFramework>net6.0</TargetFramework>' \
> -      '<TargetFramework>net7.0</TargetFramework>'
> +      '<TargetFramework>net8.0</TargetFramework>'

The upstream maintainer made a PR that updates to .NET 8: https://github.com/stakira/OpenUtau/pull/1331.
