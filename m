From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 17 Sep 2024 16:46:22 +0000
Message-ID: <342365.rc1763566237@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1763513478@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1763513478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1763566237
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,264 @@
> [...]
> +    in
> +    writeShellScriptBin "EDOPro" ''
> +      set -eu
> +      EDOPRO_DIR="$HOME/.local/share/edopro"
> +
> +      if [ ! -d $EDOPRO_DIR ]; then
> +          mkdir -p $EDOPRO_DIR
> +          cp -r ${assets.src}/{${assetsToCopy}} $EDOPRO_DIR

You wrote this code, I've made no changes
