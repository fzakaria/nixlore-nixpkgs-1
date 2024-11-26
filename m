From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix strictDeps
Date: Tue, 26 Nov 2024 00:59:09 +0000
Message-ID: <358487.rc1857527602@nixpkgs.nixlore.dev>
In-Reply-To: <358487.patch.c7fe0ba1a142@nixpkgs.nixlore.dev>
References: <358487@nixpkgs.nixlore.dev> <358487.patch.c7fe0ba1a142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358487#discussion_r1857527602
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchurl, fetchpatch, python3Packages, zlib, pkg-config, glib, overrideSDK, buildPackages
>  , pixman, vde2, alsa-lib, flex, pcre2
> -, bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, dtc, ninja, meson
> +, bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, dtc, ninja, meson, perl

```suggestion
, bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, dtc, ninja, meson
```

I don't follow; why are we adding `perl` when the package works fine without it?
