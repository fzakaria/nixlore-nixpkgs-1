From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda-build: init at 25.5.0
Date: Fri, 11 Jul 2025 16:10:28 +0000
Message-ID: <423544.rc2201145482@nixpkgs.nixlore.dev>
In-Reply-To: <423544.rc2193749986@nixpkgs.nixlore.dev>
References: <423544@nixpkgs.nixlore.dev> <423544.rc2193749986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423544#discussion_r2201145482
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conda-build/package.nix b/pkgs/by-name/co/conda-build/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  libarchive-c ? python3Packages.libarchive-c,
> +  pkginfo ? python3Packages.pkginfo,
> +  psutil ? python3Packages.psutil,
> +  pytz ? python3Packages.pytz,
> +  pyyaml ? python3Packages.pyyaml,
> +  requests ? python3Packages.requests,
> +  tqdm ? python3Packages.tqdm,
> +  conda-index ? python3Packages.conda-index,

`conda-build` got moved into python-modules anyway so this is kind of moot
