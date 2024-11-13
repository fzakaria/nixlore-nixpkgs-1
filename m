From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Wed, 13 Nov 2024 07:59:44 +0000
Message-ID: <355506.rc1839688600@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1839100774@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1839100774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1839688600
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pytestCheckHook,
> +  setuptools,
> +  cython,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rectangle-packer";
> +  version = "2.0.2";

The project doesn't include a pyproject file. is this useful anyway?
