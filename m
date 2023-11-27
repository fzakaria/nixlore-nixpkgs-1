From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KGeoTag: init at 1.4.0
Date: Mon, 27 Nov 2023 07:14:31 +0000
Message-ID: <270198.rc1405729240@nixpkgs.nixlore.dev>
In-Reply-To: <270198.patch.485684d5d81b@nixpkgs.nixlore.dev>
References: <270198@nixpkgs.nixlore.dev> <270198.patch.485684d5d81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270198#discussion_r1405729240
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kg/kgeotag/package.nix b/pkgs/by-name/kg/kgeotag/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-az/kXEhD/RGfxOMiLEcb651WVPcyBSa8B2sWOF7bz8E=";
> +  };
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +
> +  buildInputs = [ libsForQt5.libkexiv2 libsForQt5.marble ];
> +
> +  meta = with lib; {

You are missing the meta tag `mainProgram` (:
