From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyghmi: init at 1.5.77
Date: Sun, 06 Apr 2025 23:22:33 +0000
Message-ID: <383866.rc2030301211@nixpkgs.nixlore.dev>
In-Reply-To: <383866.patch.2d7004e122ce@nixpkgs.nixlore.dev>
References: <383866@nixpkgs.nixlore.dev> <383866.patch.2d7004e122ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383866#discussion_r2030301211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyghmi/default.nix b/pkgs/development/python-modules/pyghmi/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-nJEL9x/+fZT/vpAKL5qVLXYVPcMvUXT9WSEvHzOrGZU=";
> +  };
> +
> +  build-system = [ setuptools ];

```suggestion
  build-system = [ pbr setuptools ];
```
