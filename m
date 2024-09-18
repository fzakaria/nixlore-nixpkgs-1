From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Wed, 18 Sep 2024 00:03:35 +0000
Message-ID: <342670.rc1764228324@nixpkgs.nixlore.dev>
In-Reply-To: <342670.rc1764219466@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev> <342670.rc1764219466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#discussion_r1764228324
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -24,6 +25,21 @@ let
>          [ nugetDeps ]
>        else if lib.isList nugetDeps then
>          nugetDeps
> +      else if nugetDepsIsLockFile then

Agreed, using the same attribute for both is confusing.
