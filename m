From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 03:27:52 +0000
Message-ID: <343376.rc1769462666@nixpkgs.nixlore.dev>
In-Reply-To: <343376.rc1769456919@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev> <343376.rc1769456919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#discussion_r1769462666
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbqa/default.nix b/pkgs/development/python-modules/nbqa/default.nix
> @@ -1,18 +1,33 @@
>  {
>    lib,
> -  python3,
> +  buildPythonPackage,

I can do an initial `nixfmt`, but most of the manual refactoring was done because of the switch to the way that `python-modules` works.
