From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caldav: remove outdated substitutes, test with xandikos
Date: Sat, 16 Dec 2023 18:47:38 +0000
Message-ID: <274603.rc1428885993@nixpkgs.nixlore.dev>
In-Reply-To: <274603.patch.49c6c26a6220@nixpkgs.nixlore.dev>
References: <274603@nixpkgs.nixlore.dev> <274603.patch.49c6c26a6220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274603#discussion_r1428885993
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
> @@ -43,15 +44,9 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    xandikos

As is `xandikos` uses Python 3.11 even if we're testing `python310.pkgs.caldav`. Please fix!
