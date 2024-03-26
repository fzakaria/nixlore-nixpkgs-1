From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Tue, 26 Mar 2024 22:17:28 +0000
Message-ID: <283317.rc1540176601@nixpkgs.nixlore.dev>
In-Reply-To: <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1540176601
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    sha256 = "sha256-LbaXwLFDP3m1QhRHwO9uh36BEFHE2NzL4xdxTb7/S5Q=";
> +  };
> +
> +  # Install ensembl-xs, faster run using re-implementation in C of some of the Perl subroutines
> +  ensembl-xs = perlPackages.buildPerlModule rec {
> +    pname = "ensembl-xs";
> +    version = "2.3.2";
> +    src = fetchzip {

`fetchFromGitHub`?
