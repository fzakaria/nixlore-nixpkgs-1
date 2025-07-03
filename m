From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pyobjc-core,pyobjc-framework-Cocoa}: 11.0 -> 11.1
Date: Thu, 03 Jul 2025 02:08:11 +0000
Message-ID: <421831.rc2181397208@nixpkgs.nixlore.dev>
In-Reply-To: <421831.patch.9c143fceacba@nixpkgs.nixlore.dev>
References: <421831@nixpkgs.nixlore.dev> <421831.patch.9c143fceacba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421831#discussion_r2181397208
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
> @@ -26,18 +27,23 @@ buildPythonPackage rec {
>    buildInputs = [
>      darwin.libffi
>      darwin.DarwinTools
> +    xcbuild

why is xcbuild required in both buildInputs and nativeBuildInputs?
