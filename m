From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Fri, 20 Sep 2024 13:59:16 +0000
Message-ID: <342961.rc1768682450@nixpkgs.nixlore.dev>
In-Reply-To: <342961.r2318381956@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev> <342961.r2318381956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#discussion_r1768682450
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libideviceactivation/package.nix b/pkgs/by-name/li/libideviceactivation/package.nix
> @@ -1,55 +1,57 @@
> [...]
>    usbmuxd,
>  }:
> -
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation {
>    pname = "libideviceactivation";
> -  version = "1.1.1";
> +  version = "1.1.1-unstable-2024-05-29";

Not sure it is a good idea to use an unstable version of the package.
Is it required for the other changes?
