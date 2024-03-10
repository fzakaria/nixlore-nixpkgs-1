From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawd: init at 1.1.1
Date: Sun, 10 Mar 2024 13:50:58 +0000
Message-ID: <294723.rc1518859749@nixpkgs.nixlore.dev>
In-Reply-To: <294723.patch.8f9ef840ee3b@nixpkgs.nixlore.dev>
References: <294723@nixpkgs.nixlore.dev> <294723.patch.8f9ef840ee3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294723#discussion_r1518859749
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gawd/default.nix b/pkgs/development/python-modules/gawd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    ruamel-yaml
> +  ];
> +
> +  pythonImportsCheck = [ "gawd" ];
> +
> +  meta = {
> +    description = "Gawd is a Python library and command-line tool for computing syntactic differences between two GitHub Actions workflow files";
> +    homepage = "https://github.com/pooya-rostami/gawd";

meta.changelog please
