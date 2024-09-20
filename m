From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Fri, 20 Sep 2024 17:22:59 +0000
Message-ID: <342961.rc1768950811@nixpkgs.nixlore.dev>
In-Reply-To: <342961.rc1768681553@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev> <342961.rc1768681553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#discussion_r1768950811
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libideviceactivation/package.nix b/pkgs/by-name/li/libideviceactivation/package.nix
> @@ -1,55 +1,57 @@
> [...]
> +  libtool,
>    libxml2,
> -  curl,
>    usbmuxd,
>  }:
> -
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation {

In this derivation self attributes aren't required, hence why I removed it. I don't mind returning it for consistency's sake, just wanted to point that out in case you missed it.
