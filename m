From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Fri, 10 Jan 2025 21:20:21 +0000
Message-ID: <369915.rc1911411410@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc1908708329@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc1908708329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r1911411410
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +          gamemode.lib
> +          mangohud-lib
> +        ]
> +        ++ additionalLibs;
> +
> +      runtimePrograms = [
> +        xrandr
> +        mesa-demos

Indeed - there exists `pkgs.glxinfo`, but that appears to be an alias to `mesa-demos`, which I was unaware of until now. Perhaps, we should still add a comment noting why this is included here.
