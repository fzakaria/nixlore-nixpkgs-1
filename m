From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Wed, 25 Sep 2024 12:58:46 +0000
Message-ID: <344427.rc1775184843@nixpkgs.nixlore.dev>
In-Reply-To: <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev> <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#discussion_r1775184843
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  meta = {
> +    description = "A block stacking game";
> +    longDescription = ''
> +      Apotris is a block stacking game for the Gameboy Advance! It
> +      features satisfying graphics, responsive controls and a large
> +      amount of customization so that you can tailor the game to your
> +      preferences!
> +    '';

From home page:

```suggestion
    longDescription = ''
      Apotris is a multiplatform open-source block stacking game! What sets
      Apotris apart from other block stacking games is its extensive
      customization options, complemented by ultra-responsive controls that let
      you execute your moves with precision. With 14 unique game modes and a
      plethora of settings, you can tailor the game to your preferences,
      ensuring a fresh and challenging experience every time you play. Whether
      you're a casual player or a hardcore enthusiast, Apotris has something for
      everyone. You can even battle your friends using the Gameboy Advance Link
      Cable or Wireless Adapters in 2-Player Battle! While Apotris was
      originally designed for Gameboy Advance, it now supports all kinds of
      platforms, so between the ports and emulation you can play Apotris on
      almost anything.
    '';
```
