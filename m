From: "Guno327" <Guno327@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Wed, 05 Mar 2025 00:55:21 +0000
Message-ID: <378980.rc1980492762@nixpkgs.nixlore.dev>
In-Reply-To: <378980.rc1965902225@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev> <378980.rc1965902225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#discussion_r1980492762
X-GitHub-Login: Guno327
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exiled-exchange-2/package.nix b/pkgs/by-name/ex/exiled-exchange-2/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      install -m 444 -D ${desktopItem}/share/applications/exiled-exchange-2.desktop $out/share/applications/exiled-exchange-2.desktop
> +      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/exiled-exchange-2.png \
> +         $out/share/icons/hicolor/512x512/apps/exiled-exchange-2.png
> +    '';
> +
> +    meta = {
> +      mainProgram = "exiled-exchange-2";
> +      description = "Path of Exile 2 overlay program for price checking items, among many other loved features.";

I ended up just cutting off most of the description for the sake of brevity.
