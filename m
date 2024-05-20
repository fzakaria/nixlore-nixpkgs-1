From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Mon, 20 May 2024 22:06:51 +0000
Message-ID: <309096.rc1607340425@nixpkgs.nixlore.dev>
In-Reply-To: <309096.patch.45641b910784@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.patch.45641b910784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1607340425
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt310/package.nix b/pkgs/by-name/cu/cups-brother-dcpt310/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +, gnugrep
> +, coreutils
> +, ghostscript
> +, file
> +, pkgsi686Linux
> +}:
> +
> +stdenv.mkDerivation rec {

I think you can get away with `stdenvNoCC` here.
