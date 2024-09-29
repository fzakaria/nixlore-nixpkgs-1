From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Sun, 29 Sep 2024 15:03:18 +0000
Message-ID: <339059.rc1780065678@nixpkgs.nixlore.dev>
In-Reply-To: <339059.rc1772197582@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.rc1772197582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1780065678
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  postInstall = ''
> +    FAV=$out/app/data/flutter_assets/assets/icons/auth-icon.png
> +    ICO=$out/share/icons
> +
> +    install -D $FAV $ICO/ente-auth.png
> +    for size in 24 32 42 64 128 256 512; do
> +      D=$ICO/hicolor/''${s}x''${s}/apps

Fixed
