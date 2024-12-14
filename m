From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libassuan: 2.5.7 -> 3.0.2
Date: Sat, 14 Dec 2024 20:39:04 +0000
Message-ID: <364132.rc1885382482@nixpkgs.nixlore.dev>
In-Reply-To: <364132.patch.8853e2ccca9b@nixpkgs.nixlore.dev>
References: <364132@nixpkgs.nixlore.dev> <364132.patch.8853e2ccca9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364132#discussion_r1885382482
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libassuan/package.nix b/pkgs/by-name/li/libassuan/package.nix
> @@ -11,11 +11,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libassuan";
> -  version = "2.5.7";
> +  version = "3.0.1";
>  
>    src = fetchurl {
>      url = "mirror://gnupg/${pname}/${pname}-${version}.tar.bz2";

```suggestion
    url = "mirror://gnupg/libassuan/libassuan-${version}.tar.bz2";
```
#277994
