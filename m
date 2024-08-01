From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-docker: init at 3.1.1
Date: Thu, 01 Aug 2024 02:31:45 +0000
Message-ID: <331359.rc1699311851@nixpkgs.nixlore.dev>
In-Reply-To: <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
References: <331359@nixpkgs.nixlore.dev> <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331359#discussion_r1699311851
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-docker/default.nix b/pkgs/development/python-modules/pytest-docker/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-I3FSSASnUqqnZsebnu6OY0U0r924JZfztXPafF1v+18=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +  ];

```suggestion
  build-system = [ setuptools ];
```
Please use `build-system` instead.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
