From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capa: init 9.2.1
Date: Thu, 29 May 2025 20:41:14 +0000
Message-ID: <411848.rc2114717217@nixpkgs.nixlore.dev>
In-Reply-To: <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
References: <411848@nixpkgs.nixlore.dev> <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411848#discussion_r2114717217
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capa/package.nix b/pkgs/by-name/ca/capa/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "flare_capa";
> +    version = "${version}";
> +    hash = "sha256-ffXIAzuepWhWlhG18ZSLglfAVaGRoBqx5nzj5AfIbiE=";
> +  };
> +
> +  propagatedBuildInputs =

You want to use `build-system` for `setuptools`/setuptools-scm` and `dependencies` to specify python dependencies
