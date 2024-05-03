From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanji-stroke-order-font: 4.003 -> 4.004
Date: Fri, 03 May 2024 09:34:54 +0000
Message-ID: <308702.rc1588968580@nixpkgs.nixlore.dev>
In-Reply-To: <308702.rc1588959814@nixpkgs.nixlore.dev>
References: <308702@nixpkgs.nixlore.dev> <308702.rc1588959814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308702#discussion_r1588968580
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kanji-stroke-order-font/default.nix b/pkgs/data/fonts/kanji-stroke-order-font/default.nix
> @@ -1,28 +1,36 @@
> [...]
> +  inherit version;
>  
> -  src = fetchurl {
> -    url = "https://salsa.debian.org/fonts-team/fonts-kanjistrokeorders/-/archive/debian/${version}_${debianVersion}/fonts-kanjistrokeorders-debian-${version}_${debianVersion}.tar.bz2";
> -    sha256 = "1a8hxzkrfjz0h5gl9h0panzzsn7cldlklxryyzmpam23g32q6bg1";
> +  src = fetchzip {
> +    # https://github.com/NixOS/nixpkgs/issues/60157
> +    url = "https://drive.google.com/uc?export=download&id=1snpD-IQmT6fGGQjEePHdDzE2aiwuKrz4#${font}.zip";

@wegank The [homepage](https://www.nihilist.org.uk/) lists only Google Drive and Dropbox. The up-to-date packages (AUR, Gentoo, OpenBSD, Terra) all use either the Google Drive or the Dropbox.

I could mirror on either my personal website or GitHub if that would be preferable.
