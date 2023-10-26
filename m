From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.compressai: init at 1.2.4
Date: Thu, 26 Oct 2023 12:54:28 +0000
Message-ID: <263552.rc1373123381@nixpkgs.nixlore.dev>
In-Reply-To: <263552.rc1373118314@nixpkgs.nixlore.dev>
References: <263552@nixpkgs.nixlore.dev> <263552.rc1373118314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263552#discussion_r1373123381
X-GitHub-Login: GaetanLepage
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

Absolutely, done !
