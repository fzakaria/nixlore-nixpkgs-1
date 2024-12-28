From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fs: clean-up
Date: Sat, 28 Dec 2024 06:41:05 +0000
Message-ID: <349608.rc1898846748@nixpkgs.nixlore.dev>
In-Reply-To: <349608.rc1898840504@nixpkgs.nixlore.dev>
References: <349608@nixpkgs.nixlore.dev> <349608.rc1898840504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349608#discussion_r1898846748
X-GitHub-Login: Pandapip1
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

That's a bug with those packages. `build-system = [ setuptools ];` should be added to those packages.
