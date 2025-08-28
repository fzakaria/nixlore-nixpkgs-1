From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.36.00 -> 6.36.02
Date: Thu, 28 Aug 2025 05:26:10 +0000
Message-ID: <424032.rc2306217579@nixpkgs.nixlore.dev>
In-Reply-To: <424032.rc2305727437@nixpkgs.nixlore.dev>
References: <424032@nixpkgs.nixlore.dev> <424032.rc2305727437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424032#discussion_r2306217579
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -162,18 +162,15 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DCLAD_SOURCE_DIR=${clad_src}"
> -    "-DCMAKE_INSTALL_BINDIR=bin"

Thank you for finding this. I just assumed that rootcint was deprecated and that we would need to patch applgrid. We should revert instead.
