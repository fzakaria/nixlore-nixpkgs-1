From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-doc: adapt, fix build
Date: Tue, 07 May 2024 08:55:24 +0000
Message-ID: <309735.rc1592069363@nixpkgs.nixlore.dev>
In-Reply-To: <309735.rc1591907634@nixpkgs.nixlore.dev>
References: <309735@nixpkgs.nixlore.dev> <309735.rc1591907634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309735#discussion_r1592069363
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/htmldocs.nix b/pkgs/os-specific/linux/kernel/htmldocs.nix
> @@ -6,15 +6,23 @@
> [...]
>  
>  stdenv.mkDerivation {
>    pname = "linux-kernel-latest-htmldocs";
>  
>    inherit (linux_latest) version src;
>  
> +  patches = [
> +    (fetchpatch {

I added a small comment providing context for the patch.

Concerning the patch URL, it seems to be the proper way to access the patch.
I am not aware of a better way to retrieve it
