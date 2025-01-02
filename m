From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 15:16:55 +0000
Message-ID: <370254.rc1900978969@nixpkgs.nixlore.dev>
In-Reply-To: <370254.rc1900958480@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.rc1900958480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900978969
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafold3/libcifpp.patch b/pkgs/by-name/al/alphafold3/libcifpp.patch
> @@ -0,0 +1,27 @@
> [...]
> +index 0c33338..f3b6ab9 100644
> +--- a/src/alphafold3/build_data.py
> ++++ b/src/alphafold3/build_data.py
> +@@ -22,7 +22,7 @@ from alphafold3.constants.converters import chemical_component_sets_gen
> + def build_data():
> +   """Builds intermediate data."""
> +   for site_path in site.getsitepackages():
> +-    path = pathlib.Path(site_path) / 'share/libcifpp/components.cif'

This is not a core feature of the application, so there will be few updates here. Also, the intent is more explicit when patches are used, IMO.
