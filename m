From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Wed, 29 Nov 2023 22:10:18 +0000
Message-ID: <271023.rc1409925000@nixpkgs.nixlore.dev>
In-Reply-To: <271023@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1409925000
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywalfox/default.nix b/pkgs/development/python-modules/pywalfox/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {

my understanding is pywalfox is an application an not intended to be imported as python library

if that's the case, move this out of python-modules into pkgs/by-name

here is some more information https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md

also instead of using `buildPythonPackage`, use `buildPythonApplication`
