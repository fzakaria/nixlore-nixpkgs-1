From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 18 Mar 2025 12:39:26 +0000
Message-ID: <388514.rc2000955344@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2000955344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      hash = "sha256-dSzsj0lnsc1Y+D/N0cnAPbS/ZYb+qC41b/KfPmL1zI4=";
> +    };
> +    patches = [ ];
> +  });
> +in
> +python3Packages.buildPythonPackage rec {
> +  pname = "fw-fanctrl";
> +  version = "0-unstable-2025-03-09";

```suggestion
  version = "0-unstable-2025-03-09";
  pyproject = true;
```
