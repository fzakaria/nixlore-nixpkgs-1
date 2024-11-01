From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: Add `--with-col` to `configureFlags`
Date: Fri, 01 Nov 2024 08:30:33 +0000
Message-ID: <351862.rc1825579458@nixpkgs.nixlore.dev>
In-Reply-To: <351862@nixpkgs.nixlore.dev>
References: <351862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351862#discussion_r1825579458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
>      "--with-systemdtmpfilesdir=${placeholder "out"}/lib/tmpfiles.d"
>      "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
>      "--with-pager=less"
> +    "--with-col=${util-linuxMinimal}/bin/col"

Could we take it from PATH like less?
