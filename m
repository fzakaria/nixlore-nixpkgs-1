From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocollage: init at 1.4.6
Date: Mon, 01 Jan 2024 07:55:55 +0000
Message-ID: <277980.rc1438980058@nixpkgs.nixlore.dev>
In-Reply-To: <277980.rc1438944393@nixpkgs.nixlore.dev>
References: <277980@nixpkgs.nixlore.dev> <277980.rc1438944393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277980#discussion_r1438980058
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocollage/package.nix b/pkgs/by-name/ph/photocollage/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Graphical tool to make photo collage posters";
> +    homepage = "https://github.com/adrienverge/PhotoCollage";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ eliandoran ];
> +    platforms = [ "x86_64-linux" ];

@AndersonTorres , you're right, although generally I put only the platforms I actually tested on.
