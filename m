From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libassuan: 2.5.7 -> 3.0.2
Date: Sat, 14 Dec 2024 20:38:40 +0000
Message-ID: <364132.rc1885382408@nixpkgs.nixlore.dev>
In-Reply-To: <364132.patch.8853e2ccca9b@nixpkgs.nixlore.dev>
References: <364132@nixpkgs.nixlore.dev> <364132.patch.8853e2ccca9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364132#discussion_r1885382408
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libassuan/package.nix b/pkgs/by-name/li/libassuan/package.nix
> @@ -11,11 +11,11 @@
> [...]
>    pname = "libassuan";
> -  version = "2.5.7";
> +  version = "3.0.1";
>  
>    src = fetchurl {
>      url = "mirror://gnupg/${pname}/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-AQMIH/wng4ouUEeRU8oQXoc9PWXYqVkygunJTH5q+3Y=";
> +    sha256 = "sha256-yPD0LmED3qSxpqSDy1VmVOlzAsdGUwj1g2N3j5XxlLE=";

```suggestion
    hash = "sha256-yPD0LmED3qSxpqSDy1VmVOlzAsdGUwj1g2N3j5XxlLE=";
```
