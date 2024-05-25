From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Plasma 6.1
Date: Sat, 25 May 2024 06:23:27 +0000
Message-ID: <314371.rc1614381991@nixpkgs.nixlore.dev>
In-Reply-To: <314371.rc1614024400@nixpkgs.nixlore.dev>
References: <314371@nixpkgs.nixlore.dev> <314371.rc1614024400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314371#discussion_r1614381991
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plasma-wayland-protocols/default.nix b/pkgs/development/libraries/plasma-wayland-protocols/default.nix
> @@ -7,11 +7,11 @@
> [...]
>    pname = "plasma-wayland-protocols";
> -  version = "1.12.0";
> +  version = "1.13.0";
>  
>    src = fetchurl {
>      url = "mirror://kde/stable/${pname}/${pname}-${version}.tar.xz";
> -    hash = "sha256-FIO/0nnLkTyDV5tdccWPmVh2T5ukMDs2R+EAfLcNT54=";
> +    hash = "sha256-3Ud+NS9f9uasaGKGxLIrGb9aSSG4XuWn2gK7eqEV1X4=sha256-3Ud+NS9f9uasaGKGxLIrGb9aSSG4XuWn2gK7eqEV1X4=";

lol cppnix hash parsing
