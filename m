From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvistaqt: init at 0.11.2
Date: Tue, 06 May 2025 15:57:46 +0000
Message-ID: <404666.rc2075785948@nixpkgs.nixlore.dev>
In-Reply-To: <404666.rc2075744530@nixpkgs.nixlore.dev>
References: <404666@nixpkgs.nixlore.dev> <404666.rc2075744530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404666#discussion_r2075785948
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvistaqt/default.nix b/pkgs/development/python-modules/pyvistaqt/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  setuptools-scm,
> +  qtpy,
> +  pyvista,
> +}:
> +
> +buildPythonPackage rec {
> +  version = "0.11.2";
> +  pname = "pyvistaqt";

From nixpkgs python package doc:
"The two parameters, `pyproject` and `build-system` are set to avoid the legacy setuptools/distutils build"
```
* `pyproject`: Whether the pyproject format should be used. As all other formats
  are deprecated, you are recommended to set this to `true`.
```
