From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Wed, 04 Dec 2024 20:28:49 +0000
Message-ID: <361563.rc1870239340@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870191814@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870191814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1870239340
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -17,6 +17,7 @@ let
>      finalAttrs:
>      {
>        enableParallelBuilding ? true,
> +      strictDeps ? true,

This came from:

https://github.com/NixOS/nixpkgs/issues/358824

You're right that it needs documentation.
