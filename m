From: "jamesobutler" <jamesobutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Wed, 11 Dec 2024 03:03:07 +0000
Message-ID: <355116.rc1879257369@nixpkgs.nixlore.dev>
In-Reply-To: <355116.patch.1338049e989e@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.patch.1338049e989e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1879257369
X-GitHub-Login: jamesobutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slicer3d/package.nix b/pkgs/by-name/sl/slicer3d/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +        url = "https://www.open-mpi.org/software/hwloc/v${lib.versions.majorMinor hwloc_version}/downloads/hwloc-${hwloc_version}.tar.bz2";
> +        sha256 = "sha256-OUMzGEJI1jyycIqXblfwUzfQO7UMM6owl/9cWnSoUWQ=";
> +      };
> +    }
> +  );
> +
> +  desktopItem = makeDesktopItem {
> +    name = "Slicer3D";

For clarification this application is not named “Slicer 3D”. The name is “3D Slicer”. 

- https://slicer.readthedocs.io/en/latest/user_guide/about.html#the-3d-slicer-name-and-logo
- https://github.com/Slicer/Slicer/blob/main/README.md
