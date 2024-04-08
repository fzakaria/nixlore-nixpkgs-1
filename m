From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 11.0 -> 11.0.2
Date: Mon, 08 Apr 2024 17:10:49 +0000
Message-ID: <300022.rc1556165572@nixpkgs.nixlore.dev>
In-Reply-To: <300022.patch.e989382eb6a9@nixpkgs.nixlore.dev>
References: <300022@nixpkgs.nixlore.dev> <300022.patch.e989382eb6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300022#discussion_r1556165572
X-GitHub-Login: SuperSandro2000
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

We can remove fetchurl from inputs now.
