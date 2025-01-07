From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openresolv,dhcpcd}: mark support for OpenBSD
Date: Tue, 07 Jan 2025 06:09:50 +0000
Message-ID: <371601.rc1904949721@nixpkgs.nixlore.dev>
In-Reply-To: <371601.rc1904793966@nixpkgs.nixlore.dev>
References: <371601@nixpkgs.nixlore.dev> <371601.rc1904793966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371601#discussion_r1904949721
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openresolv/package.nix b/pkgs/by-name/op/openresolv/package.nix
> @@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://roy.marples.name/projects/openresolv";
>      license = lib.licenses.bsd2;
>      maintainers = [ ];
> -    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
> +    platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.openbsd;

done :3
