From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Wed, 11 Dec 2024 07:53:15 +0000
Message-ID: <355116.rc1879535729@nixpkgs.nixlore.dev>
In-Reply-To: <355116.rc1879257369@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.rc1879257369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1879535729
X-GitHub-Login: pluiedev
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

Somewhat confusingly, the `name` attribute is actually the *filename* (as in this desktop file would be called `Slicer3D.desktop`), and the actual human-readable name is under `desktopName`
