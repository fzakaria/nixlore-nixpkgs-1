From: "Sakooooo" <Sakooooo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnamed-sdvx-clone: init at 0.6.0
Date: Sun, 29 Sep 2024 17:06:53 +0000
Message-ID: <345325.rc1780089468@nixpkgs.nixlore.dev>
In-Reply-To: <345325.rc1780087690@nixpkgs.nixlore.dev>
References: <345325@nixpkgs.nixlore.dev> <345325.rc1780087690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345325#discussion_r1780089468
X-GitHub-Login: Sakooooo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  wrapperScript = writeShellScriptBin "usc-game-wrapped" ''
> +    DATA_PATH=$HOME/.config/usc
> +    mkdir -p $DATA_PATH
> +
> +    cp -r @out@/bin/audio $DATA_PATH
> +    cp -r @out@/bin/fonts $DATA_PATH
> +    cp -r @out@/bin/skins $DATA_PATH
> +    cp -r @out@/bin/LightPlugins $DATA_PATH

usually just required for first run as the game by default looks for those files that are usually bundled with the binary then its usually just supposed to stay there unmodified but maybe ill do that
