From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: 3.67 -> 4.13
Date: Wed, 06 Mar 2024 19:36:28 +0000
Message-ID: <293828.rc1515060027@nixpkgs.nixlore.dev>
In-Reply-To: <293828.patch.0d1ecdafe58e@nixpkgs.nixlore.dev>
References: <293828@nixpkgs.nixlore.dev> <293828.patch.0d1ecdafe58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293828#discussion_r1515060027
X-GitHub-Login: sikmir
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

Why? It's still ON by default https://github.com/d99kris/nchat/blob/15b08991bfd8ac10440934691a036bd4a959f4dd/CMakeLists.txt#L46
