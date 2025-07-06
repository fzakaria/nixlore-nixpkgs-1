From: "toyboot4e" <toyboot4e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pyobjc-core,pyobjc-framework-Cocoa}: 11.0 -> 11.1
Date: Sun, 06 Jul 2025 22:10:40 +0000
Message-ID: <421831.rc2188667147@nixpkgs.nixlore.dev>
In-Reply-To: <421831.rc2188546556@nixpkgs.nixlore.dev>
References: <421831@nixpkgs.nixlore.dev> <421831.rc2188546556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421831#discussion_r2188667147
X-GitHub-Login: toyboot4e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
> @@ -25,19 +26,21 @@ buildPythonPackage rec {
> [...]
>    buildInputs = [
>      darwin.libffi
> -    darwin.DarwinTools
>    ];
>  
>    nativeBuildInputs = [
>      darwin.DarwinTools # sw_vers
> +    xcbuild # xcrun

Yes it was only for `xcrun`, so I removed `xcbuild` dependency. Thank you!
