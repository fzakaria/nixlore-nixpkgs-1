From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Fri, 12 Jul 2024 09:09:05 +0000
Message-ID: <325630.rc1675559045@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.1d3663186c37@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.1d3663186c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1675559045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shark/package.nix b/pkgs/by-name/sh/shark/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    };
> +
> +    # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/tree/develop/SuperBuild/patches/SHARK?ref_type=heads
> +    # patch of hdf5 seems to be not needed based on latest master branch of shark as HDF5 has been removed
> +    # c.f https://github.com/Shark-ML/Shark/commit/221c1f2e8abfffadbf3c5ef7cf324bc6dc9b4315
> +        patches = [
> +            ./shark-2-ext-num-literals-all.diff
> +        ];

```suggestion
    patches = [
      ./shark-2-ext-num-literals-all.diff
    ];
```
