From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use HTTPS sources where possible
Date: Sun, 13 Jul 2025 16:08:24 +0000
Message-ID: <423837.rc2203437652@nixpkgs.nixlore.dev>
In-Reply-To: <423837.patch.464f61e36532@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev> <423837.patch.464f61e36532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837#discussion_r2203437652
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
>        })
>      ]
>      ++ lib.optional withSharewareData (fetchzip {
> -      url = "http://icculus.org/rott/share/1rott13.zip";
> +      url = "https://icculus.org/rott/share/1rott13.zip";
>        hash = "sha256-l0pP+mNPAabGh7LZrwcB6KOhPRSycrZpAlPVTyDXc6Y=";
>        stripRoot = false;
>      });

For anyone testing this: This one is behind a conditional and needs special attention.
