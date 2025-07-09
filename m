From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda-build: init at 25.5.0
Date: Wed, 09 Jul 2025 01:45:04 +0000
Message-ID: <423544.rc2193749986@nixpkgs.nixlore.dev>
In-Reply-To: <423544.r2999557628@nixpkgs.nixlore.dev>
References: <423544@nixpkgs.nixlore.dev> <423544.r2999557628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423544#discussion_r2193749986
X-GitHub-Login: 0xda157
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

this seems like a very bad way to do things, if someone wants to override one of these packages they can just pass an overridden version of python3Packages
