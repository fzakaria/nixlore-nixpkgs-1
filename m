From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.linuxpy: init at 0.20.0
Date: Thu, 21 Nov 2024 13:16:04 +0000
Message-ID: <353823.rc1852044661@nixpkgs.nixlore.dev>
In-Reply-To: <353823.patch.8fb22f131508@nixpkgs.nixlore.dev>
References: <353823@nixpkgs.nixlore.dev> <353823.patch.8fb22f131508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353823#discussion_r1852044661
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linuxpy/default.nix b/pkgs/development/python-modules/linuxpy/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  python312Packages,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "linuxpy";
> +  version = "0.20.0";
> +

```suggestion
  pyproject = true;

```
You may need to add setuptools to build-system if the package needs it.
