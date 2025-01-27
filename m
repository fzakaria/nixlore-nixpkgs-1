From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Mon, 27 Jan 2025 11:27:37 +0000
Message-ID: <365953.rc1930375767@nixpkgs.nixlore.dev>
In-Reply-To: <365953.rc1920138249@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.rc1920138249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r1930375767
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -55,7 +55,8 @@ let
>    ];
>  in
>  stdenv.mkDerivation {
> -  name = "broadcom-sta-${version}-${kernel.version}";

Maybe we could make it a convention to add the kernel version to the derivation `version`.

i.e. `version = "1.2.3-${kernel.version}";`
