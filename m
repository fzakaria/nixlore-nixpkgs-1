From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iota-desktop: init at 2.0.12
Date: Sun, 27 Apr 2025 04:02:22 +0000
Message-ID: <402073.rc2061995477@nixpkgs.nixlore.dev>
In-Reply-To: <402073.patch.7f09234dba82@nixpkgs.nixlore.dev>
References: <402073@nixpkgs.nixlore.dev> <402073.patch.7f09234dba82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402073#discussion_r2061995477
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iota-desktop/package.nix b/pkgs/by-name/fi/firefly-iota-desktop/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  inherit pname version src;
> +
> +  extraPkgs = pkgs: [ pkgs.libsecret ];
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/applications $out/share/pixmaps
> +    cp ${appimageContents}/desktop.desktop $out/share/applications/firefly-iota-desktop.desktop
> +    cp ${appimageContents}/desktop.png $out/share/pixmaps/firefly-iota-desktop.png

using install instead would be better
