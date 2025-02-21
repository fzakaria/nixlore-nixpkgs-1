From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab-vim: init at 4.1.4
Date: Fri, 21 Feb 2025 12:54:18 +0000
Message-ID: <383891.rc1965431486@nixpkgs.nixlore.dev>
In-Reply-To: <383891.patch.f8f7f45376b9@nixpkgs.nixlore.dev>
References: <383891@nixpkgs.nixlore.dev> <383891.patch.f8f7f45376b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383891#discussion_r1965431486
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab-vim/default.nix b/pkgs/development/python-modules/jupyterlab-vim/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hatch-jupyter-builder
> +    hatch-nodejs-version
> +  ];
> +
> +  propagatedBuildInputs = [ jupyterlab ];
> +  pythonImportsCheck = [ "jupyterlab_vim" ];
> +
> +  doCheck = false;

Should be explained why they're disabled
