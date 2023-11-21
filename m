From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satty: init at 0.7.0
Date: Tue, 21 Nov 2023 17:33:50 +0000
Message-ID: <268980.rc1400942336@nixpkgs.nixlore.dev>
In-Reply-To: <268980.patch.aa92c1f31747@nixpkgs.nixlore.dev>
References: <268980@nixpkgs.nixlore.dev> <268980.patch.aa92c1f31747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268980#discussion_r1400942336
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cairo
> +    gdk-pixbuf
> +    glib
> +    gtk4
> +    libadwaita
> +    pango
> +  ];
> +

```suggestion

  passthru .updateScript = unstableGitUpdater { };

```
