From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] another-redis-desktop-manager: init at 1.7.1
Date: Sat, 16 Aug 2025 00:29:41 +0000
Message-ID: <389131.rc2280066705@nixpkgs.nixlore.dev>
In-Reply-To: <389131.patch.3ebb9622ee8d@nixpkgs.nixlore.dev>
References: <389131@nixpkgs.nixlore.dev> <389131.patch.3ebb9622ee8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389131#discussion_r2280066705
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/another-redis-desktop-manager/package.nix b/pkgs/by-name/an/another-redis-desktop-manager/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    ;
> +  extraPkgs = pkgs: [
> +    libxshmfence
> +  ];
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/applications
> +    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/0x0/apps/another-redis-desktop-manager.png $out/share/icons/hicolor/0x0/apps/another-redis-desktop-manager.png
> +    cat > $out/share/applications/another-redis-desktop-manager.desktop  << EOF

use copyDesktopItems
