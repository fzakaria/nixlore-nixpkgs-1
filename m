From: "toyboot4e" <toyboot4e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pyobjc-core,pyobjc-framework-Cocoa}: 11.0 -> 11.1
Date: Sat, 05 Jul 2025 10:42:00 +0000
Message-ID: <421831.rc2187084882@nixpkgs.nixlore.dev>
In-Reply-To: <421831.rc2181397208@nixpkgs.nixlore.dev>
References: <421831@nixpkgs.nixlore.dev> <421831.rc2181397208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421831#discussion_r2187084882
X-GitHub-Login: toyboot4e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
> @@ -26,18 +27,23 @@ buildPythonPackage rec {
>    buildInputs = [
>      darwin.libffi
>      darwin.DarwinTools
> +    xcbuild

It's a rather Python problem though. I've switched to `nativeBuildInputs`, I'm 95% sure it's correct!
