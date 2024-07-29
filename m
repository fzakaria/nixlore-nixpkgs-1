From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.locationsharinglib: drop nose dependency; modernize
Date: Mon, 29 Jul 2024 07:54:12 +0000
Message-ID: <330786.rc1694762609@nixpkgs.nixlore.dev>
In-Reply-To: <330786.rc1694755788@nixpkgs.nixlore.dev>
References: <330786@nixpkgs.nixlore.dev> <330786.rc1694755788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330786#discussion_r1694762609
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locationsharinglib/default.nix b/pkgs/development/python-modules/locationsharinglib/default.nix
> @@ -1,65 +1,53 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "locationsharinglib";
>    version = "5.0.3";
> -  format = "setuptools";
> -
> -  disabled = pythonOlder "3.7";

Fixed
