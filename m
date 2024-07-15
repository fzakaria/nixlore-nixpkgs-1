From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dendropy: 4.5.1 -> 5.0.2
Date: Mon, 15 Jul 2024 02:23:23 +0000
Message-ID: <326199.rc1677264830@nixpkgs.nixlore.dev>
In-Reply-To: <326199.rc1677251335@nixpkgs.nixlore.dev>
References: <326199@nixpkgs.nixlore.dev> <326199.rc1677251335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326199#discussion_r1677264830
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paup/package.nix b/pkgs/by-name/pa/paup/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  zlib,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "paup";
> +  version = "4.0a168";
> +
> +  src = fetchurl {

This isn't a tarball. It's literally a gzipped executable.
