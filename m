From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Thu, 10 Oct 2024 14:13:35 +0000
Message-ID: <347640.rc1795525606@nixpkgs.nixlore.dev>
In-Reply-To: <347640.patch.226f9c8f73ba@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev> <347640.patch.226f9c8f73ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1795525606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-dummy/default.nix b/pkgs/development/python-modules/git-dummy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  typer,
> +  pydantic-settings,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "git-dummy";
> +  version = "0.1.2";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
please use the new style described in language-frameworks/python.

You probably need to add setuptools to build-system
