From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 10 Oct 2024 10:59:53 +0000
Message-ID: <345554.rc1795206523@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.90b1a0b35395@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.90b1a0b35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1795206523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfatfs/default.nix b/pkgs/development/python-modules/pyfatfs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  setuptools-scm,
> +  fs,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyfatfs";
> +  version = "1.1.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
