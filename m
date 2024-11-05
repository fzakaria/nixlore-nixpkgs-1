From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxcontrib-moderncmakedomain init at 3.29.0
Date: Tue, 05 Nov 2024 15:13:24 +0000
Message-ID: <305426.rc1829533569@nixpkgs.nixlore.dev>
In-Reply-To: <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
References: <305426@nixpkgs.nixlore.dev> <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305426#discussion_r1829533569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pname = "sphinxcontrib_moderncmakedomain";
> +    hash = "sha256-NYfe8kH/JXfQu+8RgQoILp3sG3ij1LSgZiQLXz3BtbI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    sphinx
> +  ];

```suggestion
  build-system = [
    hatchling
  ];
  
  dependencies = [
    sphinx
  ];
```
that's the new syntax that should be used with pyproject = true
