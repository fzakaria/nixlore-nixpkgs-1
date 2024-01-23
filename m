From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: unstable-2023-10-17 -> 2.2.0-unstable-2024-01-20
Date: Tue, 23 Jan 2024 12:01:15 +0000
Message-ID: <283181.rc1463168841@nixpkgs.nixlore.dev>
In-Reply-To: <283181.rc1463150351@nixpkgs.nixlore.dev>
References: <283181@nixpkgs.nixlore.dev> <283181.rc1463150351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283181#discussion_r1463168841
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
> @@ -8,72 +8,72 @@
>  , jdupes
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenvNoCC.mkDerivation rec {
>    pname = "nordic";
> -  version = "unstable-2023-10-17";
> +  version = "unstable-2024-01-20";

this is first time I am interacting with you, very much impressed with your contribution to nixpkgs :heart:
