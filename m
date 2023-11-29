From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quantum-espresso: 6.6 -> 7.2
Date: Wed, 29 Nov 2023 08:56:30 +0000
Message-ID: <270650.rc1408955441@nixpkgs.nixlore.dev>
In-Reply-To: <270650.patch.46d88a276cab@nixpkgs.nixlore.dev>
References: <270650@nixpkgs.nixlore.dev> <270650.patch.46d88a276cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270650#discussion_r1408955441
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmbd/package.nix b/pkgs/by-name/li/libmbd/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    EOF
> +  '';
> +
> +  nativeBuildInputs = [ cmake gfortran ];
> +
> +  buildInputs = [ blas lapack scalapack ];
> +
> +  propagatedBuildInputs = [mpi];

```suggestion
  propagatedBuildInputs = [ mpi ];
```
