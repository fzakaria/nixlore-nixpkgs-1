From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sun, 17 Dec 2023 14:34:36 +0000
Message-ID: <273807.rc1429177488@nixpkgs.nixlore.dev>
In-Reply-To: <273807.patch.fe2a639aa74b@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.patch.fe2a639aa74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1429177488
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -12,52 +53,67 @@ stdenv.mkDerivation {
> [...]
> -    "--infodir=$info/share/info"
> -    "--enable-hdb-openldap-module"
> -    "--with-sqlite3=${sqlite.dev}"
>  
> -  # ugly, --with-libedit is not enought, it fall back to bundled libedit
>      "--with-libedit-include=${libedit.dev}/include"
>      "--with-libedit-lib=${libedit}/lib"
> -    "--with-openssl=${openssl.dev}"

is `--with-openssl` not needed anymore?
