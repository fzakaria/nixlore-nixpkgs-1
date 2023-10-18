From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alpine-make-rootfs: init
Date: Wed, 18 Oct 2023 13:44:24 +0000
Message-ID: <261828.rc1363910861@nixpkgs.nixlore.dev>
In-Reply-To: <261828.r1685127316@nixpkgs.nixlore.dev>
References: <261828@nixpkgs.nixlore.dev> <261828.r1685127316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261828#discussion_r1363910861
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/alpine-make-rootfs/default.nix b/pkgs/tools/virtualization/alpine-make-rootfs/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper
> +# All of the below are used in the alpine-make-rootfs script.
> +, apk-tools, coreutils, findutils, gnugrep, gnused, gnutar, gzip, rsync, util-linux, wget
> +}:
> +stdenv.mkDerivation rec {

```suggestion
{ stdenv, lib, fetchFromGitHub, makeWrapper, apk-tools, coreutils, findutils, gnugrep, gnused, gnutar, gzip, rsync, util-linux, wget
}:

stdenv.mkDerivation rec {
```
