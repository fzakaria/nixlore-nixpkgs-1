From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Tue, 25 Mar 2025 17:02:08 +0000
Message-ID: <386646.rc2012550791@nixpkgs.nixlore.dev>
In-Reply-To: <386646.patch.9d1654b9816a@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev> <386646.patch.9d1654b9816a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#discussion_r2012550791
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  fetchFromGitHub,
> +  stdenv,
> +  python3Full,
> +  makeWrapper,
> +  makeDesktopItem,
> +}:
> +let
> +  pkgVersion = "5.12.2";

Why name it `pkgVersion` instead of `version`? With just `version` its also possible to inherit instead of insert for the derivation version.
