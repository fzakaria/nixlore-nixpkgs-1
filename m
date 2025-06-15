From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ats2: fix build
Date: Sun, 15 Jun 2025 11:13:45 +0000
Message-ID: <414951.rc2147566654@nixpkgs.nixlore.dev>
In-Reply-To: <414951.patch.617a1010b506@nixpkgs.nixlore.dev>
References: <414951@nixpkgs.nixlore.dev> <414951.patch.617a1010b506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414951#discussion_r2147566654
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/ats2/package.nix b/pkgs/by-name/at/ats2/package.nix
> @@ -37,9 +37,19 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +      ln -sf ../../../../../share/Makefile.gen contrib/atscntrb/atscntrb-hx-cstream/SATS/DOCUGEN/Makefile.gen
> +      ln -sf ../../../../../share/Makefile.gen contrib/atscntrb/atscntrb-hx-intinf/SATS/DOCUGEN/Makefile.gen
> +      ln -sf ../../../../../share/Makefile.gen contrib/atscntrb/atscntrb-hx-libgmp/SATS/DOCUGEN/Makefile.gen
> +      ln -sf ../../../../../share/Makefile.gen contrib/atscntrb/atscntrb-hx-libjson-c/SATS/DOCUGEN/Makefile.gen
> +      ln -sf ../../../../../share/Makefile.gen contrib/atscntrb/atscntrb-hx-libpcre/SATS/DOCUGEN/Makefile.gen
> +      ln -sf ../../../../../../share/Makefile.gen npm-utils/contrib/atscntrb/atscntrb-hx-libcairo/SATS/DOCUGEN/Makefile.gen
> +      ln -sf ../../../../../../share/Makefile.gen npm-utils/contrib/atscntrb/atscntrb-hx-libsdl2/SATS/DOCUGEN/Makefile.gen

Maybe we can come up with something smarter than this?
