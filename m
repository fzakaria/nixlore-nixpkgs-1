From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:48:41 +0000
Message-ID: <374302.rc2091938187@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091938187
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> +index 505d547..43e1714 100644
> +--- a/subprojects/appmenu-gtk-module/src/gtk-2.0/meson.build
> ++++ b/subprojects/appmenu-gtk-module/src/gtk-2.0/meson.build
> +@@ -3,5 +3,4 @@ gtk2_module = shared_module(
> +     dependencies: gtk2_parser_dep,
> +     c_args: '-Wno-deprecated-declarations',
> +     install: true,
> +-    install_dir: join_paths(gtk2.get_variable(pkgconfig:'libdir'),'gtk-2.0','modules')

Should not be needed as long we select GTK 3 module to install.
