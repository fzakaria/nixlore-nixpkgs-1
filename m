From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Fri, 21 Feb 2025 17:16:05 +0000
Message-ID: <378980.rc1965902225@nixpkgs.nixlore.dev>
In-Reply-To: <378980.patch.87a30e12c58b@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev> <378980.patch.87a30e12c58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#discussion_r1965902225
X-GitHub-Login: Adda0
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

```suggestion
      description = "Path of Exile 2 overlay for price checking of items, among many other loved features";
```
Making the description simpler and removing the trailing dot. May be beneficial to check `longDescription` attribute and split the descriptions.
