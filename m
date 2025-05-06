From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvistaqt: init at 0.11.2
Date: Tue, 06 May 2025 15:34:52 +0000
Message-ID: <404666.rc2075744530@nixpkgs.nixlore.dev>
In-Reply-To: <404666.patch.ec782ac87de0@nixpkgs.nixlore.dev>
References: <404666@nixpkgs.nixlore.dev> <404666.patch.ec782ac87de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404666#discussion_r2075744530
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

```suggestion
  pname = "pyvistaqt";
  pyproject = true;
```
