From: "Sakooooo" <Sakooooo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnamed-sdvx-clone: init at 0.6.0
Date: Sun, 29 Sep 2024 17:17:43 +0000
Message-ID: <345325.rc1780091576@nixpkgs.nixlore.dev>
In-Reply-To: <345325.rc1780087690@nixpkgs.nixlore.dev>
References: <345325@nixpkgs.nixlore.dev> <345325.rc1780087690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345325#discussion_r1780091576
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

done
