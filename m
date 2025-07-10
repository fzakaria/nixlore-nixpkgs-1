From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optolith: init at 1.5.2
Date: Thu, 10 Jul 2025 06:43:15 +0000
Message-ID: <423788.rc2196745138@nixpkgs.nixlore.dev>
In-Reply-To: <423788.rc2196295375@nixpkgs.nixlore.dev>
References: <423788@nixpkgs.nixlore.dev> <423788.rc2196295375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423788#discussion_r2196745138
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optolith/package.nix b/pkgs/by-name/op/optolith/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "optolith";
> +  version = "1.5.2";
> +
> +  src = requireFile rec {
> +    name = "989002-Optolith_1.5.2.tar.gz";
> +    sha256 = "0n7lg4x2yg4a3mxa4bv5bchanm21418ffiw74m2pdwk2zjq8908a";

ftr, this also needed converting the hash to SRI format `nix hash convert --hash-algo sha256 --to sri 0n7lg4x2yg4a3mxa4bv5bchanm21418ffiw74m2pdwk2zjq8908a`
