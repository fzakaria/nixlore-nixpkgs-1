From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postprocessd: init at 0.3.0
Date: Tue, 10 Sep 2024 09:46:53 +0000
Message-ID: <338795.rc1751632750@nixpkgs.nixlore.dev>
In-Reply-To: <338795.rc1749340823@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev> <338795.rc1749340823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795#discussion_r1751632750
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
> @@ -54,6 +54,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      - current working directory (`./data/postprocess.sh`)
> +      - `$XDG_CONFIG_HOME/megapixels/postprocess.sh`
> +      - SYSCONFDIR (`/etc/megapixels/postprocess.sh`)
> +      - DATADIR (`/usr/share/megapixels/postprocess.sh` on non-NixOS and `/nix/store/hash-megapixels-version/share/megapixels/postprocess.sh` on NixOS)
> +
> +      The Megapixels package itself ships with a postprocessing script in `/nix/store/hash-megapixels-version/share/megapixels/postprocess.sh`.
> +
> +      Megapixels also searches for extra postprocessor scripts in DATADIR (`/usr/share/megapixels/postprocessor.d/` on non-NixOS and `/nix/store/hash-megapixels-version/share/megapixels/postprocessor.d/` on NixOS). This file does not exist on NixOS because Megapixels does not ship with any extra postprocessor scripts.

Ok.
