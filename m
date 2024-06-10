From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensta: Add new package
Date: Mon, 10 Jun 2024 13:54:44 +0000
Message-ID: <298013.rc1633296311@nixpkgs.nixlore.dev>
In-Reply-To: <298013.patch.5b8762d55049@nixpkgs.nixlore.dev>
References: <298013@nixpkgs.nixlore.dev> <298013.patch.5b8762d55049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298013#discussion_r1633296311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +let
> +  cudd = stdenv.mkDerivation rec {
> +    pname = "cudd";
> +    version = "3.0.0";
> +
> +    src = fetchurl {

Please use fetchFromGitHub
