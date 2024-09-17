From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lammps and python312Packages.lammps related fixes
Date: Tue, 17 Sep 2024 16:27:20 +0000
Message-ID: <342532.rc1763541975@nixpkgs.nixlore.dev>
In-Reply-To: <342532@nixpkgs.nixlore.dev>
References: <342532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342532#discussion_r1763541975
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps-mpi/package.nix b/pkgs/by-name/la/lammps-mpi/package.nix
> @@ -0,0 +1,13 @@
> +{

The definition of `lamps-mpi` should probably still go into `all-packages.nix` (if I read this correctly: https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme)
