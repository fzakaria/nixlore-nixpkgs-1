From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmap: use pkgs.autoAddDriverRunpath
Date: Sun, 31 Mar 2024 14:51:22 +0000
Message-ID: <300290.rc1545707928@nixpkgs.nixlore.dev>
In-Reply-To: <300290.rc1545505746@nixpkgs.nixlore.dev>
References: <300290@nixpkgs.nixlore.dev> <300290.rc1545505746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300290#discussion_r1545707928
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -1,6 +1,6 @@
>  { mkDerivation, lib, fetchFromGitHub, cmake, boost179, ceres-solver, eigen,
>    freeimage, glog, libGLU, glew, qtbase,
> -  config,
> +  config, autoAddDriverRunpath,

done
