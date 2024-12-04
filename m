From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Wed, 04 Dec 2024 21:59:26 +0000
Message-ID: <361563.rc1870336996@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870191814@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870191814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1870336996
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -17,6 +17,7 @@ let
>      finalAttrs:
>      {
>        enableParallelBuilding ? true,
> +      strictDeps ? true,

Oh okay, makes sense. Saw another PR that adds a little description to it so now I have an idea how it works.
