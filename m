From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add GnuPG 2.5.2
Date: Sat, 14 Dec 2024 20:45:19 +0000
Message-ID: <365221.rc1885383982@nixpkgs.nixlore.dev>
In-Reply-To: <365221.patch.565e4b648670@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev> <365221.patch.565e4b648670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221#discussion_r1885383982
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgpg-error/package.nix b/pkgs/by-name/li/libgpg-error/package.nix
> @@ -15,23 +20,16 @@
> [...]
>      outputBin = "out";
>    };
> -in stdenv.mkDerivation (rec {
> +in
> +stdenv.mkDerivation (rec {
>    pname = "libgpg-error";
> -  version = "1.50";
> +  version = "1.51";

see https://github.com/NixOS/nixpkgs/pull/361339
