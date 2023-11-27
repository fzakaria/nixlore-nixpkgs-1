From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KGeoTag: init at 1.4.0
Date: Mon, 27 Nov 2023 07:13:52 +0000
Message-ID: <270198.rc1405728794@nixpkgs.nixlore.dev>
In-Reply-To: <270198.patch.485684d5d81b@nixpkgs.nixlore.dev>
References: <270198@nixpkgs.nixlore.dev> <270198.patch.485684d5d81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270198#discussion_r1405728794
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kg/kgeotag/package.nix b/pkgs/by-name/kg/kgeotag/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  buildInputs = [ libsForQt5.libkexiv2 libsForQt5.marble ];
> +
> +  meta = with lib; {
> +    homepage = "https://kgeotag.kde.org/";
> +    description = "A stand-alone photo geotagging program";
> +    changelog = "https://invent.kde.org/graphics/kgeotag/-/blob/master/CHANGELOG.rst";
> +    license = licenses.gpl3;

The license should be either gpl3Only or gpl3Plus unstead of gpl3. That is because gpl3 is deprecated.
