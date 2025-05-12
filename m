From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Mon, 12 May 2025 18:02:03 +0000
Message-ID: <406283.rc2085184492@nixpkgs.nixlore.dev>
In-Reply-To: <406283.rc2084172004@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev> <406283.rc2084172004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#discussion_r2085184492
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -25,8 +28,17 @@ buildPythonPackage rec {
>          --replace-fail '"setuptools>=64,<74"' '"setuptools"'
>    '';
> 
> +  dependencies = [
> +    typing-extensions
> +  ];
> +
>    nativeBuildInputs = [

No. Please read the docs about the difference between build-system and dependencies.
