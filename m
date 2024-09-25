From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Wed, 25 Sep 2024 15:55:59 +0000
Message-ID: <344427.rc1775498819@nixpkgs.nixlore.dev>
In-Reply-To: <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev> <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#discussion_r1775498819
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  libXfixes,
> +  libXcursor,
> +  libXi,
> +  libXScrnSaver,
> +  makeDesktopItem,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
let
  version = "4.0.2"
in
stdenv.mkDerivation {
```

Could you remove the `rec` keyword? (ref: https://nix.dev/guides/best-practices#recursive-attribute-set-rec)
