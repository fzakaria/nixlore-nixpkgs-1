From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxwitness-client: init at 6.0.3.40736
Date: Wed, 02 Jul 2025 12:09:17 +0000
Message-ID: <421568.rc2179888336@nixpkgs.nixlore.dev>
In-Reply-To: <421568.rc2178350697@nixpkgs.nixlore.dev>
References: <421568@nixpkgs.nixlore.dev> <421568.rc2178350697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421568#discussion_r2179888336
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    qt6Packages.qtwebview
> +    wayland
> +    xorg.libxcb
> +    xorg.libxkbfile
> +    xorg.xcbutilimage
> +    xorg.xcbutilkeysyms
> +    xorg.xcbutilrenderutil
> +    xorg.xcbutilwm

Fixed, and also refactored the whole derivation a little bit.
