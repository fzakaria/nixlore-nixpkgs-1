From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocollage: init at 1.4.6
Date: Thu, 07 Mar 2024 20:16:20 +0000
Message-ID: <277980.rc1516766252@nixpkgs.nixlore.dev>
In-Reply-To: <277980.rc1516734877@nixpkgs.nixlore.dev>
References: <277980@nixpkgs.nixlore.dev> <277980.rc1516734877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277980#discussion_r1516766252
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocollage/package.nix b/pkgs/by-name/ph/photocollage/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  buildInputs = [
> +    gdk-pixbuf
> +  ];
> +
> +  nativeBuildInputs = [
> +    gettext
> +    gobject-introspection
> +    wrapGAppsHook

@doronbehar , should be OK now. How did you notice that the the binary was wrapped twice when building locally?
