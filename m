From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: init at 1.20.1
Date: Wed, 01 Nov 2023 08:56:25 +0000
Message-ID: <264729.rc1378539749@nixpkgs.nixlore.dev>
In-Reply-To: <264729.r1707790045@nixpkgs.nixlore.dev>
References: <264729@nixpkgs.nixlore.dev> <264729.r1707790045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264729#discussion_r1378539749
X-GitHub-Login: natsukium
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

I think this package is an application but not a library.
If so, could you please use `buildPythonApplication` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function
