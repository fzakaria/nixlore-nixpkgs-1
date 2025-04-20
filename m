From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kahip: init at 3.18
Date: Sun, 20 Apr 2025 16:04:39 +0000
Message-ID: <400133.rc2051756498@nixpkgs.nixlore.dev>
In-Reply-To: <400133.rc2051755757@nixpkgs.nixlore.dev>
References: <400133@nixpkgs.nixlore.dev> <400133.rc2051755757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400133#discussion_r2051756498
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchpatch2,
> +  cmake,
> +  mpi,
> +  metis,
> +  python3,

I am satisfied with less inputs. 

Is this a common convention, any issue or discussion on this.
