From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:38:49 +0000
Message-ID: <374302.rc2091925478@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091925478
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> +     mate_desktop = configure_file(input : 'appmenu-mate.plugin.desktop.in',
> +                output : 'appmenu-mate.desktop.in',
> + 			   configuration : cdata)
> +@@ -32,7 +32,7 @@ if mate_found
> + endif
> + 
> + if xfce_found
> +-    xfce_applet_datadir = join_paths(xp.get_variable(pkgconfig:'prefix'),datadir,'xfce4','panel','plugins')

Same as for MATE, no variables https://gitlab.xfce.org/xfce/xfce4-panel/-/blob/11bb13e3a4e177cb8a204f6b58fc4364e22b48e3/libxfce4panel/libxfce4panel-2.0.pc.in
