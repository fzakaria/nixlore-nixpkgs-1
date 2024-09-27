From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Fri, 27 Sep 2024 13:46:22 +0000
Message-ID: <342961.rc1778659618@nixpkgs.nixlore.dev>
In-Reply-To: <342961.rc1768681553@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev> <342961.rc1768681553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#discussion_r1778659618
X-GitHub-Login: clebs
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

I originally also had this without finalattrs and was told it should always be used.
