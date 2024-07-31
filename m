From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Wed, 31 Jul 2024 12:37:47 +0000
Message-ID: <329403.rc1698438213@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1698438213
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    repo = "datalad-next";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-fqP6nG2ncDRg48kvlsmPjNBOzfQp9+7wTcGvsYVrRzA=";
> +  };
> +
> +  nativeBuildInputs = [ git ];
> +
> +  build-system = [ setuptools ];

As I remember, we discuss change `versioneer` in `datalad-next`
