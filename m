From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.28 -> 0.4.32
Date: Wed, 26 Jun 2024 07:01:26 +0000
Message-ID: <318995.rc1654246731@nixpkgs.nixlore.dev>
In-Reply-To: <318995.rc1654242602@nixpkgs.nixlore.dev>
References: <318995@nixpkgs.nixlore.dev> <318995.rc1654242602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318995#discussion_r1654246731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -374,11 +374,11 @@ let
> [...]
> -            { x86_64-linux = "sha256-VGNMf5/DgXbgsu1w5J1Pmrukw+7UO31BNU+crKVsX5k="; }
> +            { x86_64-linux = ""; }
>            else
>              {
> -              x86_64-linux = "sha256-uOoAyMBLHPX6jzdN43b5wZV5eW0yI8sCDD7BSX2h4oQ=";
> -              aarch64-linux = "sha256-+SnGKY9LIT1Qhu/x6Uh7sHRaAEjlc//qyKj1m4t16PA=";
> +              x86_64-linux = "";
> +              aarch64-linux = "";

Yes, this is a WIP. I am stuck on https://github.com/NixOS/nixpkgs/pull/318995#issuecomment-2176902636.

I will mark this PR as draft.
