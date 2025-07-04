From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgns: init at 4.5.0
Date: Fri, 04 Jul 2025 03:53:22 +0000
Message-ID: <422205.rc2184265003@nixpkgs.nixlore.dev>
In-Reply-To: <422205.patch.c49a11ff5b96@nixpkgs.nixlore.dev>
References: <422205@nixpkgs.nixlore.dev> <422205.patch.c49a11ff5b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422205#discussion_r2184265003
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgns/package.nix b/pkgs/by-name/cg/cgns/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  gfortran,
> +  tk,
> +  hdf5,
> +  xorg,
> +  libGLU,
> +  withTools ? false,

Maybe just building them and separate output (`outputs = [ "out" "bin" "dev" ];`)
