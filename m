From: "fqidz" <fqidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfcgal: init at 1.5.2
Date: Thu, 29 Aug 2024 00:18:12 +0000
Message-ID: <338058.rc1735418396@nixpkgs.nixlore.dev>
In-Reply-To: <338058.rc1735415462@nixpkgs.nixlore.dev>
References: <338058@nixpkgs.nixlore.dev> <338058.rc1735415462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338058#discussion_r1735418396
X-GitHub-Login: fqidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/SFCGAL/package.nix b/pkgs/by-name/sf/SFCGAL/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  gmp,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sfcgal";
> +  version = "1.5.2";
> +
> +  src = fetchurl {

I have not. Thank you, I don't know why I didn't check if that was a thing.
