From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pydbus: patch python311 compat
Date: Mon, 30 Oct 2023 23:37:18 +0000
Message-ID: <263669.rc1376904049@nixpkgs.nixlore.dev>
In-Reply-To: <263669.patch.0ec908a1b084@nixpkgs.nixlore.dev>
References: <263669@nixpkgs.nixlore.dev> <263669.patch.0ec908a1b084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263669#discussion_r1376904049
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydbus/default.nix b/pkgs/development/python-modules/pydbus/default.nix
> @@ -1,21 +1,36 @@
> [...]
> +, fetchFromGitHub
> +, pygobject3
> +}:
>  
>  buildPythonPackage rec {
>    pname = "pydbus";
>    version = "0.6.0";
> +  pyproejct = true;

Minor spelling mistake: `pyproejct` -> `pyproject`.
