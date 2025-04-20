From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kahip: init at 3.18
Date: Sun, 20 Apr 2025 14:47:08 +0000
Message-ID: <400133.rc2051739995@nixpkgs.nixlore.dev>
In-Reply-To: <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
References: <400133@nixpkgs.nixlore.dev> <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400133#discussion_r2051739995
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs = [
> +    mpi
> +    metis
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILDPYTHONMODULE" pythonSupport)

Does this need an entry in `pkgs/top-level/python-packages.nix`?
