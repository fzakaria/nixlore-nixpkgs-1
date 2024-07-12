From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 03:28:45 +0000
Message-ID: <326406.rc1675087265@nixpkgs.nixlore.dev>
In-Reply-To: <326406.rc1675053726@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev> <326406.rc1675053726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#discussion_r1675087265
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -263,6 +263,11 @@ in rec {
>          ln -s libsandbox.1.tbd $out/lib/libsandbox.tbd
>        '';
>      };
> +
> +    simd = stdenv.mkDerivation {

I also marked this one to build locally since its only purpose is to provide an unversioned reference that `overrideSDK` can replace.
