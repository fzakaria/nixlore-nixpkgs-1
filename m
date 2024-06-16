From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kvmtool: unstable-2023-07-12 -> 0-unstable-2024-04-09
Date: Sun, 16 Jun 2024 10:51:03 +0000
Message-ID: <320221.rc1641782610@nixpkgs.nixlore.dev>
In-Reply-To: <320221.patch.b1ece0f65eaf@nixpkgs.nixlore.dev>
References: <320221@nixpkgs.nixlore.dev> <320221.patch.b1ece0f65eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320221#discussion_r1641782610
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -1,12 +1,13 @@
> -{ stdenv, fetchzip, lib, dtc }:
> +{ stdenv, fetchgit, lib, dtc }:
>  
>  stdenv.mkDerivation {
>    pname = "kvmtool";
> -  version = "unstable-2023-07-12";
> +  version = "unstable-2024-06-16";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
