From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Mon, 12 May 2025 08:59:41 +0000
Message-ID: <406283.rc2084188092@nixpkgs.nixlore.dev>
In-Reply-To: <406283.rc2084171637@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev> <406283.rc2084171637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#discussion_r2084188092
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -25,8 +28,17 @@ buildPythonPackage rec {
>          --replace-fail '"setuptools>=64,<74"' '"setuptools"'
>    '';
> 
> +  dependencies = [

I'd personally also keep `dependencies` and `buildInputs` grouped together, as you suggest.

But this feels like a case of https://github.com/NixOS/nixpkgs/issues/387072, where the feedback comes across as overly nit-picky, especially when no rational is provided :wink:
