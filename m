From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viewnior: switch to gtk3 PR
Date: Sun, 20 Oct 2024 03:27:11 +0000
Message-ID: <349819.rc1807595867@nixpkgs.nixlore.dev>
In-Reply-To: <349819.patch.e547a1fe90d2@nixpkgs.nixlore.dev>
References: <349819@nixpkgs.nixlore.dev> <349819.patch.e547a1fe90d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349819#discussion_r1807595867
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/viewnior/default.nix b/pkgs/applications/graphics/viewnior/default.nix
> @@ -45,6 +36,21 @@ stdenv.mkDerivation rec {
> [...]
> +          webp-pixbuf-loader
> +          librsvg
> +        ];
> +      }
> +    }"
> +
> +    gappsWrapperArgs+=(
> +      --set-default GDK_BACKEND x11

Why is this? Please add annotation.
