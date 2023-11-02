From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: init at 1.20.1
Date: Thu, 02 Nov 2023 02:08:18 +0000
Message-ID: <264729.rc1379504020@nixpkgs.nixlore.dev>
In-Reply-To: <264729.rc1378539749@nixpkgs.nixlore.dev>
References: <264729@nixpkgs.nixlore.dev> <264729.rc1378539749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264729#discussion_r1379504020
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dotbot/default.nix b/pkgs/development/python-modules/dotbot/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, fetchPypi
> +, pytestCheckHook
> +, pyyaml
> +}:
> +
> +buildPythonPackage rec {

in here https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#limitations it says that packages defined using `pkgs.python3Packages.callPackage` should not be migrated, is that right? does it apply for this package?
