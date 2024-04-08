From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 11.0 -> 11.0.2
Date: Mon, 08 Apr 2024 22:47:27 +0000
Message-ID: <300022.rc1556504500@nixpkgs.nixlore.dev>
In-Reply-To: <300022.rc1556165572@nixpkgs.nixlore.dev>
References: <300022@nixpkgs.nixlore.dev> <300022.rc1556165572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300022#discussion_r1556504500
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -106,13 +106,6 @@ in stdenv.mkDerivation {
>  
>    patches = [
>      ./0001-Use-protobuf-gradle-plugin.patch
> -    # we use fetchurl since the fetchpatch normalization strips the whole diff
> -    # https://github.com/NixOS/nixpkgs/issues/266556
> -    (fetchurl {

Fixed.
