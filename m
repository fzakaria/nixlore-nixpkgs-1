From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 15:51:41 +0000
Message-ID: <320189.rc1672559698@nixpkgs.nixlore.dev>
In-Reply-To: <320189.patch.0c9bad7f0971@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.patch.0c9bad7f0971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672559698
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pyyaml
> +    requests
> +    scikit-rf
> +    scipy
> +    semver
> +    setuptools
> +    reprint
> +    verilogae

```suggestion
    colormath
    cycler
    h5py
    joblib
    more-itertools
    pandas
    pint
    pyarrow
    pyyaml
    requests
    scikit-rf
    scipy
    numpy
    semver
    reprint
    verilogae
```
Please propagate only what is required.
https://gitlab.com/dmt-development/dmt-core/-/blob/Version_2.1.0/setup.py?ref_type=tags#L49-67
