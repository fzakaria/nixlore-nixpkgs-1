From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Wed, 18 Sep 2024 03:09:20 +0000
Message-ID: <342365.rc1764333853@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1763513796@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1763513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1764333853
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,264 @@
> [...]
> +        "sound"
> +        "textures"
> +        "WindBot"
> +      ];
> +    in
> +    writeShellScriptBin "EDOPro" ''
> +      set -eu
> +      EDOPRO_DIR="$HOME/.local/share/edopro"

You forgot that ${} is overridden for nix to do its evals, unless theres another way to write it in bash I'm not sure how to.
