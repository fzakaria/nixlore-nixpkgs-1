From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Thu, 09 May 2024 00:25:55 +0000
Message-ID: <310112.rc1594831924@nixpkgs.nixlore.dev>
In-Reply-To: <310112.rc1594332459@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev> <310112.rc1594332459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#discussion_r1594831924
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
> @@ -98,8 +99,9 @@ stdenv.mkDerivation {
>      ocamlPackages.fdkaac
>      ocamlPackages.flac
>      ocamlPackages.frei0r
> -    ocamlPackages.gd4o
> +    ocamlPackages.gd
>      ocamlPackages.graphics
> +    # ocamlPackages.gstreamer

I was confused as to why gstreamer was not detected, realized it was just not included later. Added it commented out as it is broken, but as a reminder for why it isn't part of the build.

This is a big enough missing feature that I think spelling it out is warranted in this case.
