From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctpv: fix img previews and correct dependency
Date: Wed, 14 May 2025 11:48:40 +0000
Message-ID: <403288.rc2088750719@nixpkgs.nixlore.dev>
In-Reply-To: <403288.patch.d16d20a4f5cd@nixpkgs.nixlore.dev>
References: <403288@nixpkgs.nixlore.dev> <403288.patch.d16d20a4f5cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403288#discussion_r2088750719
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctpv/package.nix b/pkgs/by-name/ct/ctpv/package.nix
> @@ -52,11 +53,14 @@ stdenv.mkDerivation rec {
> [...]
>            jq # for json files
> +          poppler-utils # for pdf files
>            ueberzug # for image files on X11
>          ]
>        }";
>    '';
>  
> +  patches = [ ./use-polite-flag.patch ];

Add upstream PR link here
