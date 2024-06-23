From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyclonedds-python: init at 0.10.5
Date: Sun, 23 Jun 2024 19:41:25 +0000
Message-ID: <322015.rc1650170270@nixpkgs.nixlore.dev>
In-Reply-To: <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
References: <322015@nixpkgs.nixlore.dev> <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322015#discussion_r1650170270
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclonedds-python/default.nix b/pkgs/development/python-modules/cyclonedds-python/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-MN3Z5gqsD+cr5Awmsia9+uCHL/a2KQP2uMS13rVc1Hw=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  buildInputs = [ cyclonedds ];
> +
> +  pythonPath = [ rich-click ];

```suggestion
  dependencies = [ rich-click ];
```

`pythonPath` is deprecated in favor of PEP517 lingo.
