From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badwolf: 1.2.2 -> 1.3.0
Date: Fri, 02 Feb 2024 05:16:11 +0000
Message-ID: <269354.rc1475548284@nixpkgs.nixlore.dev>
In-Reply-To: <269354.patch.cdbd36d59704@nixpkgs.nixlore.dev>
References: <269354@nixpkgs.nixlore.dev> <269354.patch.cdbd36d59704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269354#discussion_r1475548284
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/badwolf/default.nix b/pkgs/applications/networking/browsers/badwolf/default.nix
> @@ -1,38 +1,37 @@
> [...]
>      export PREFIX=$out
>    '';
>  
> -  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
> +  dontAddPrefix = true;
>  
> -  buildInputs = [ webkitgtk libxml2 gettext glib glib-networking ];
> +  nativeBuildInputs = [ pkg-config ninja ed ];

`wrapGAppsHook` should still be needed.
