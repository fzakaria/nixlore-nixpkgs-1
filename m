From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpack: add ISO C binding and top arpack-mpi attribute
Date: Tue, 10 Dec 2024 07:51:39 +0000
Message-ID: <357259.rc1877521045@nixpkgs.nixlore.dev>
In-Reply-To: <357259.rc1876328532@nixpkgs.nixlore.dev>
References: <357259@nixpkgs.nixlore.dev> <357259.rc1876328532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357259#discussion_r1877521045
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1738,6 +1738,8 @@ with pkgs;
>      stdenv = gccStdenv;
>    };
>  
> +  arpack-mpi = callPackage ../by-name/ar/arpack/package.nix { useMpi = true; };

Good suggestion. I'll push an update commit.
