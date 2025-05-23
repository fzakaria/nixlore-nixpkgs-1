From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Fri, 23 May 2025 19:03:38 +0000
Message-ID: <410234.rc2105257653@nixpkgs.nixlore.dev>
In-Reply-To: <410234.patch.91aa338ee763@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev> <410234.patch.91aa338ee763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#discussion_r2105257653
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix b/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    gobject-introspection
> +    gtk4
> +    adwaita-icon-theme
> +  ];
> +
> +  buildPhase = ''
> +    make -C ./examples/gtk-4/demos/
> +  '';

```suggestion
  sourceRoot = "${src}/examples/gtk-4/demos/";
```
