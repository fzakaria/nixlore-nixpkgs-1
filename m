From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus: support kernel 6.7
Date: Sun, 11 Feb 2024 22:37:49 +0000
Message-ID: <286083.rc1485679017@nixpkgs.nixlore.dev>
In-Reply-To: <286083.patch.4b809a7a61fe@nixpkgs.nixlore.dev>
References: <286083@nixpkgs.nixlore.dev> <286083.patch.4b809a7a61fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286083#discussion_r1485679017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
> @@ -1,8 +1,8 @@
> -{ lib, stdenv, fetchFromGitHub, kernel, bc }:
> +{ lib, stdenv, fetchFromGitHub, kernel, bc, fetchpatch }:
>  
>  stdenv.mkDerivation {
>    pname = "rtl8188eus-aircrack";
> -  version = "${kernel.version}-unstable-2023-09-21";
> +  version = "${kernel.version}-unstable-2023-09-21-patched";

```suggestion
  version = "${kernel.version}-unstable-2023-09-21";
```
we don't do that
