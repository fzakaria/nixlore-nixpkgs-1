From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waytrogen: init at 0.5.8
Date: Wed, 22 Jan 2025 17:29:35 +0000
Message-ID: <374883.rc1925707546@nixpkgs.nixlore.dev>
In-Reply-To: <374883.patch.3473edffb04c@nixpkgs.nixlore.dev>
References: <374883@nixpkgs.nixlore.dev> <374883.patch.3473edffb04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374883#discussion_r1925707546
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    install -Dm644 org.Waytrogen.Waytrogen.gschema.xml -t $out/share/gsettings-schemas/$name/glib-2.0/schemas
> +    glib-compile-schemas $out/share/gsettings-schemas/$name/glib-2.0/schemas
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 waytrogen.desktop $out/share/applications/waytrogen.desktop
> +    install -Dm644 README-Assets/WaytrogenLogo.svg $out/share/icons/hicolor/scalable/apps/waytrogen.svg
> +  '';

Can you also add `versionCheckHook` is possible please ?
