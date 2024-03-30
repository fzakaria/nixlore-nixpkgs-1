From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmap: use pkgs.autoAddDriverRunpath
Date: Sat, 30 Mar 2024 22:31:32 +0000
Message-ID: <300290.rc1545505746@nixpkgs.nixlore.dev>
In-Reply-To: <300290.patch.47bd04c9d8ef@nixpkgs.nixlore.dev>
References: <300290@nixpkgs.nixlore.dev> <300290.patch.47bd04c9d8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300290#discussion_r1545505746
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -1,6 +1,6 @@
>  { mkDerivation, lib, fetchFromGitHub, cmake, boost179, ceres-solver, eigen,
>    freeimage, glog, libGLU, glew, qtbase,
> -  config,
> +  config, autoAddDriverRunpath,

Chances are this will be nixfmt-ed one day, let's make new arguments one per line now
