From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto-rng-eio: init at 1.1.0
Date: Fri, 06 Dec 2024 11:36:54 +0000
Message-ID: <362377.rc1873134406@nixpkgs.nixlore.dev>
In-Reply-To: <362377.rc1873130218@nixpkgs.nixlore.dev>
References: <362377@nixpkgs.nixlore.dev> <362377.rc1873130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362377#discussion_r1873134406
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "mirage-crypto-rng-eio";
> +
> +  inherit (mirage-crypto) version src;
> +
> +  duneVersion = "3";
> +

Ok, fixed.
