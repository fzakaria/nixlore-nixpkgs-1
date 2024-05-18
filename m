From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sat, 18 May 2024 17:16:57 +0000
Message-ID: <296581.rc1605820841@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1605775833@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1605775833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1605820841
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
> @@ -3,31 +3,34 @@
> [...]
> +, libxkbcommon
> +, mesa
> +, seatd
> +, wayland
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "asusctl";

It is not :) ty for noticing.
