From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bongocat: init at 0.6.2
Date: Tue, 08 Jul 2025 12:14:54 +0000
Message-ID: <422358.rc2192347753@nixpkgs.nixlore.dev>
In-Reply-To: <422358.patch.dc45a9c7c449@nixpkgs.nixlore.dev>
References: <422358@nixpkgs.nixlore.dev> <422358.patch.dc45a9c7c449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422358#discussion_r2192347753
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bongocat/package.nix b/pkgs/by-name/bo/bongocat/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 target/${stdenv.hostPlatform.config}/release/bongo-cat $out/libexec/bongocat
> +    install -Dm644 src-tauri/icons/32x32.png $out/share/icons/hicolor/32x32/apps/bongocat.png
> +    install -Dm644 src-tauri/BongoCat.desktop $out/share/applications/BongoCat.desktop
> +
> +    mkdir -p $out/dist
> +    cp -r dist/* $out/dist/

run the file that requires the dist folder
