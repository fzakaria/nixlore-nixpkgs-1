From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] noi: init at 0.4.0
Date: Mon, 10 Mar 2025 08:52:18 +0000
Message-ID: <368250.rc1986850581@nixpkgs.nixlore.dev>
In-Reply-To: <368250.patch.63627834cb41@nixpkgs.nixlore.dev>
References: <368250@nixpkgs.nixlore.dev> <368250.patch.63627834cb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368250#discussion_r1986850581
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noi/package.nix b/pkgs/by-name/no/noi/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    X-AppImage-Version=${version}
> +    X-AppImage-Arch=x86_64
> +    EOL
> +    chmod +x $out/share/applications/noi.desktop
> +    install -D ${appimageContents}/usr/lib/noi/resources/icons/icon.png $out/share/icons/hicolor/256x256/apps/noi.png
> +  '';
> +  meta = {
> +    description = "Power Your World with AI - Explore, Extend, Empower";

Please put a proper description here
