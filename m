From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear: 2020.3.19 -> 2024.1.1
Date: Sun, 02 Mar 2025 19:40:29 +0000
Message-ID: <386331.rc1976700211@nixpkgs.nixlore.dev>
In-Reply-To: <386331.rc1976580673@nixpkgs.nixlore.dev>
References: <386331@nixpkgs.nixlore.dev> <386331.rc1976580673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386331#discussion_r1976700211
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/flightgear/default.nix b/pkgs/games/flightgear/default.nix
> @@ -94,7 +95,7 @@ stdenv.mkDerivation rec {
>      udev
>      fltk13
>      apr
> -    qtbase
> +    qt5.full

done, not sure how launcher was working before without required libs
