From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lammps and python312Packages.lammps related fixes
Date: Mon, 30 Sep 2024 06:14:14 +0000
Message-ID: <342532.rc1780493708@nixpkgs.nixlore.dev>
In-Reply-To: <342532.rc1763541975@nixpkgs.nixlore.dev>
References: <342532@nixpkgs.nixlore.dev> <342532.rc1763541975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342532#discussion_r1780493708
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps-mpi/package.nix b/pkgs/by-name/la/lammps-mpi/package.nix
> @@ -0,0 +1,13 @@
> +{

@markuskowa I moved the `lammps-mpi` move away from `all-packages.nix` to https://github.com/NixOS/nixpkgs/pull/342621 . As I want to get the important commits of this PR merged, as it seems we agree upon them. I rebased, and removed that commit.
