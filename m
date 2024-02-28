From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Wed, 28 Feb 2024 19:39:15 +0000
Message-ID: <287077.rc1506488195@nixpkgs.nixlore.dev>
In-Reply-To: <287077.rc1495088381@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.rc1495088381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1506488195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -69,47 +69,49 @@ let
> [...]
> -        qttranslations
> -        qtvirtualkeyboard
> -        qtwebchannel
> -        qtwebengine
> -        qtwebsockets
> -        qtwebview
> -      ] ++ lib.optionals (!stdenv.isDarwin) [ qtwayland libglvnd ])) { };
> +      full = callPackage

It is a bug in nixpkgs-fmt that the after the callPackage a line break is added. Also it makes the entire PR looking bigger than it is.
