From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.beniget: 0.4.1 -> 0.4.2.post1
Date: Tue, 13 Aug 2024 15:19:44 +0000
Message-ID: <333208.rc1715488372@nixpkgs.nixlore.dev>
In-Reply-To: <333208.patch.c338237e0e32@nixpkgs.nixlore.dev>
References: <333208@nixpkgs.nixlore.dev> <333208.patch.c338237e0e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333208#discussion_r1715488372
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
> @@ -51,9 +57,9 @@ buildPythonPackage rec {
>      ln -s '${lib.getDev xsimd}'/include/xsimd pythran/
>    '';
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [

Thanks for these changes, I'd like semantic changes to appear in a separate commit.
