From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fs: clean-up
Date: Sat, 28 Dec 2024 06:46:28 +0000
Message-ID: <349608.rc1898848255@nixpkgs.nixlore.dev>
In-Reply-To: <349608.rc1898840504@nixpkgs.nixlore.dev>
References: <349608@nixpkgs.nixlore.dev> <349608.rc1898840504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349608#discussion_r1898848255
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
> @@ -30,13 +29,10 @@ buildPythonPackage rec {
> [...]
>  
> -  buildInputs = [ glibcLocales ];
> -
>    dependencies = [
>      six
>      appdirs
>      pytz
> -    setuptools

The stacktrace literally points to this package... the `__init__.py` is attempting to access a nonexistent module
