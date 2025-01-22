From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pineflash: init at 0.5.5
Date: Wed, 22 Jan 2025 21:34:36 +0000
Message-ID: <369458.rc1926000825@nixpkgs.nixlore.dev>
In-Reply-To: <369458.rc1925874398@nixpkgs.nixlore.dev>
References: <369458@nixpkgs.nixlore.dev> <369458.rc1925874398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369458#discussion_r1926000825
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/applications"
> +    cp ./assets/Pineflash.desktop "$out/share/applications/Pineflash.desktop"
> +    mkdir -p "$out/share/pixmaps"
> +    cp ./assets/pine64logo.png "$out/share/pixmaps/pine64logo.png"
> +  '';
> +

PineFlash, annoyingly, has no `--version` (or `--help`). I’m not familiar enough with nix-update to know if there’s a way to work around that.
