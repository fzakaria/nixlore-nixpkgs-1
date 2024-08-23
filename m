From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 18:50:40 +0000
Message-ID: <336824.rc1729391152@nixpkgs.nixlore.dev>
In-Reply-To: <336824.patch.e6bca73d0144@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.patch.e6bca73d0144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729391152
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
> @@ -25,7 +25,6 @@ runCommandLocal "nuget-to-nix" {
>        curl
>        gnugrep
>        gawk
> -      dotnet-sdk

Wouldn't this be a breaking change since it now retrieves the dotnet from path (which isn't guaranteed to be there)?
