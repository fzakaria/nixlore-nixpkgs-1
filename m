From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psychopy: init at 2023.2.4
Date: Wed, 20 Dec 2023 17:26:35 +0000
Message-ID: <274862.rc1432994320@nixpkgs.nixlore.dev>
In-Reply-To: <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
References: <274862@nixpkgs.nixlore.dev> <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274862#discussion_r1432994320
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +  version = "0.3.0";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-yldy6Tc/PPd3KnEeZdt2XENh3PbU5lxdiMuHnp7j9aY=";
> +  };
> +  format = "setuptools";
> +  doCheck = false;
> +}

Please add `pythonImportsCheck = [ ... ]` to Python packages.
