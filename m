From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: 3.67 -> 4.13
Date: Wed, 06 Mar 2024 19:43:17 +0000
Message-ID: <293828.rc1515067609@nixpkgs.nixlore.dev>
In-Reply-To: <293828.rc1515060027@nixpkgs.nixlore.dev>
References: <293828@nixpkgs.nixlore.dev> <293828.rc1515060027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293828#discussion_r1515067609
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nchat/default.nix b/pkgs/applications/networking/instant-messengers/nchat/default.nix
> @@ -30,10 +32,6 @@ stdenv.mkDerivation rec {
>      zlib
>    ] ++ lib.optionals stdenv.isDarwin [ AppKit Cocoa Foundation ];
>  
> -  cmakeFlags = [
> -    "-DHAS_WHATSAPP=OFF" # go module build required

It is turned off automatically after not finding go https://github.com/d99kris/nchat/blob/15b08991bfd8ac10440934691a036bd4a959f4dd/CMakeLists.txt#L61
