From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.virtual-glob: init at 0.2.0
Date: Sat, 28 Dec 2024 05:40:33 +0000
Message-ID: <367475.rc1898824412@nixpkgs.nixlore.dev>
In-Reply-To: <367475.patch.ccc74115160d@nixpkgs.nixlore.dev>
References: <367475@nixpkgs.nixlore.dev> <367475.patch.ccc74115160d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367475#discussion_r1898824412
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtual-glob/default.nix b/pkgs/development/python-modules/virtual-glob/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    testing = [
> +      pytest
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "virtual_glob"
> +  ];

```suggestion
  ];

  nativeCheckInputs = [ pytestCheckHook ];
```
