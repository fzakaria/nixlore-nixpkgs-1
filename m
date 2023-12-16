From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sat, 16 Dec 2023 09:58:48 +0000
Message-ID: <273807.rc1428760938@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1425769992@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1425769992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1428760938
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -1,65 +1,126 @@
> [...]
> -    "--enable-hdb-openldap-module"
> -    "--with-sqlite3=${sqlite.dev}"
> +    "--bindir=${placeholder "out"}/bin"
> +    "--sbindir=${placeholder "out"}/sbin"
> +    "--libexecdir=${placeholder "out"}/libexec/heimdal"
> +    "--mandir=${placeholder "man"}/share/man"
> +    "--infodir=${placeholder "man"}/share/info"
> +    "--includedir=${placeholder "dev"}/include"

That's neat!
