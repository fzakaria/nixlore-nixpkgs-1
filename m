From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Wed, 17 Jul 2024 01:15:31 +0000
Message-ID: <327446.rc1680235953@nixpkgs.nixlore.dev>
In-Reply-To: <327446.r2181580028@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.r2181580028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1680235953
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qwt/default.nix b/pkgs/development/python-modules/qwt/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "PlotPyStack";
> +    repo = "PythonQwt";
> +    rev = "v${version}";
> +    hash = "sha256-SfedLlnq8mtAg5UeHkugmYCt6RnvnlRLdjBML+P6yVs=";
> +  };

```suggestion
  };
  
  build-system = [ setuptools ];
```
