From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Sat, 22 Jun 2024 15:37:35 +0000
Message-ID: <321785.rc1649733557@nixpkgs.nixlore.dev>
In-Reply-To: <321785.patch.859183c05892@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.patch.859183c05892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1649733557
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -126016,22 +126016,21 @@ self: {
> [...]
> -       librarySystemDepends = [ gnome-keyring ];
> +       librarySystemDepends = [ libgnome-keyring ];
>         libraryPkgconfigDepends = [ libgnome-keyring ];
>         libraryToolDepends = [ c2hs ];
>         description = "Bindings for libgnome-keyring";
>         license = lib.licenses.gpl3Only;
>         badPlatforms = lib.platforms.darwin;
> -     }) {inherit (pkgs.gnome) gnome-keyring;

Opened https://github.com/NixOS/cabal2nix/pull/625 for that.
