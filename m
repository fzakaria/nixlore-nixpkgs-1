From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] GNOME updates 2025-07-13
Date: Tue, 15 Jul 2025 07:55:57 +0000
Message-ID: <424850.rc2206729226@nixpkgs.nixlore.dev>
In-Reply-To: <424850.rc2203488496@nixpkgs.nixlore.dev>
References: <424850@nixpkgs.nixlore.dev> <424850.rc2203488496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424850#discussion_r2206729226
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
> @@ -71,10 +73,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +                lib.makeBinPath [
> +                  common-updater-scripts
> +                ]
> +              }
> +              update-source-version libglycin --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
> +            ''
> +          ];
> +          # Experimental feature: do not copy!

> Yes, I am aware of this line when copying, I assume @jtojnar's idea is to discourage using outside Nixpkgs.

Yeah, that was my intention.
