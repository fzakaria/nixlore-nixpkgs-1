From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyter-themes: init at 0.20.0
Date: Tue, 24 Jun 2025 14:45:23 +0000
Message-ID: <417866.rc2164230132@nixpkgs.nixlore.dev>
In-Reply-To: <417866.patch.deaa2123a24e@nixpkgs.nixlore.dev>
References: <417866@nixpkgs.nixlore.dev> <417866.patch.deaa2123a24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417866#discussion_r2164230132
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-themes/default.nix b/pkgs/development/python-modules/jupyter-themes/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  dependencies = [
> +    lesscpy
> +    matplotlib
> +    notebook
> +  ];
> +
> +  pythonImportsCheck = [ "jupyterthemes" ];
> +

add pytestCheckHook too, please
