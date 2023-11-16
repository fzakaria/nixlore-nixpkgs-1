From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wireshark: 4.0.10 -> 4.2.0
Date: Thu, 16 Nov 2023 20:00:58 +0000
Message-ID: <267899.rc1396266397@nixpkgs.nixlore.dev>
In-Reply-To: <267899.patch.9479c06213ab@nixpkgs.nixlore.dev>
References: <267899@nixpkgs.nixlore.dev> <267899.patch.9479c06213ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267899#discussion_r1396266397
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -87,30 +87,30 @@ stdenv.mkDerivation rec {
> [...]
> +    lua5
>      lz4
> -    snappy
> -    zstd
>      minizip
> -    c-ares
> -    glib
> +    nghttp2

I belive that nghttp3 and opencore-amr should be added as well:
```
wireshark-qt> -- The following OPTIONAL packages have not been found:
wireshark-qt>  * Git
wireshark-qt>  * NGHTTP3, HTTP/3 C library and tools, <https://nghttp2.org>
wireshark-qt>    Header decompression in HTTP3
wireshark-qt>  * AMRNB, AMRNB decoder, <https://sourceforge.net/p/opencore-amr>
wireshark-qt>    Support for AMRNB codec in RTP player
```
