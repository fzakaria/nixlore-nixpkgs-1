From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.firebase-admin: init at 6.6.0
Date: Sun, 02 Feb 2025 20:08:29 +0000
Message-ID: <375130.rc1938569260@nixpkgs.nixlore.dev>
In-Reply-To: <375130.patch.8cae4b0d6959@nixpkgs.nixlore.dev>
References: <375130@nixpkgs.nixlore.dev> <375130.patch.8cae4b0d6959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375130#discussion_r1938569260
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firebase-admin/default.nix b/pkgs/development/python-modules/firebase-admin/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-BjYo/H5CBII9KjefhGUiEeLKBAAsnQABX+21R4pR8wE=";
> +  };
> +
> +  disabled = pythonOlder "3.8";
> +
> +  buildInputs = [ setuptools ];
> +
> +  build-system = [ hatchling ];

```suggestion
  buildInputs = [ setuptools ];

  build-system = [
    hatchling
    setuptools
  ];
```
