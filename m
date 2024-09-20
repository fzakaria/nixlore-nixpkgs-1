From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Fri, 20 Sep 2024 15:49:52 +0000
Message-ID: <342961.rc1768851571@nixpkgs.nixlore.dev>
In-Reply-To: <342961.rc1768682450@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev> <342961.rc1768682450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#discussion_r1768851571
X-GitHub-Login: ghost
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

We do need an unstable version since the last release is from more than 4 years ago and the developer doesn't want to create new releases/tags.
It's the same reason for why the rest of their packages were made unstable as well.
That and because the developer usually responds to the bug reporters to build the packages from master before reporting and what is in the distro's repos are from the old releases.
