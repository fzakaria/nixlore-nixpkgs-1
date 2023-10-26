From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.compressai: init at 1.2.4
Date: Thu, 26 Oct 2023 12:50:30 +0000
Message-ID: <263552.rc1373118314@nixpkgs.nixlore.dev>
In-Reply-To: <263552.patch.65575bb2c0b5@nixpkgs.nixlore.dev>
References: <263552@nixpkgs.nixlore.dev> <263552.patch.65575bb2c0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263552#discussion_r1373118314
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/compressai/default.nix b/pkgs/development/python-modules/compressai/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    pybind11
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [
> +    ipywidgets
> +    jupyter

These optional dependencies should go to `passthru.optional-dependencies`
