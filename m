From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Wed, 29 Nov 2023 22:37:49 +0000
Message-ID: <271023.rc1409946314@nixpkgs.nixlore.dev>
In-Reply-To: <271023.rc1409925000@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.rc1409925000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1409946314
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywalfox/default.nix b/pkgs/development/python-modules/pywalfox/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {

- only python packages that intended to be imported in python are placed in python-modules.
- nixpkgs is currently in process  of migrating from all-packages.nix into by-name structure, therefore all new packages ( except some things  like python modules ) go there.

as for name clash that you are concerned about, In nixpkgs we can choose any name for it that makes sense.

i this case more correct name for package would be `pywalfox-native` ? ( open to suggestions )
