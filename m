From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 07:40:32 +0000
Message-ID: <320189.rc1656627036@nixpkgs.nixlore.dev>
In-Reply-To: <320189.r2144517887@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.r2144517887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1656627036
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmt-core/package.nix b/pkgs/by-name/dm/dmt-core/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pythonPackages.pyarrow
> +    pythonPackages.requests
> +    reprint
> +    verilogae
> +    pythonPackages.setuptools
> +  ];
> +
> +  nativeCheckInputs = [ pythonPackages.pytest ];

```suggestion
    python3Packages.colorama
    python3Packages.colormath
    python3Packages.cycler
    python3Packages.h5py
    python3Packages.joblib
    python3Packages.matplotlib
    python3Packages.more-itertools
    python3Packages.packaging
    python3Packages.pandas
    python3Packages.pint
    python3Packages.pyarrow
    python3Packages.pyqtgraph
    python3Packages.pyyaml
    python3Packages.requests
    python3Packages.scikit-rf
    python3Packages.scipy
    python3Packages.semver
    python3Packages.setuptools
    reprint
    verilogae
  ];

  nativeCheckInputs = [ python3Packages.pytest ];
```
Sorting in alphabetical order makes the most sense.
