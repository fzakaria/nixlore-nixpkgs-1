From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Tue, 07 Nov 2023 19:25:10 +0000
Message-ID: <266099.rc1385450161@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1385450161
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -1,122 +1,236 @@
> [...]
> -    owner = "leethomason";
> -    repo = "tinyxml2";
> -    rev = "9a89766acc42ddfa9e7133c7d81a5bda108a0ade";
> -    hash = "sha256-YGAe4+Ttv/xeou+9FoJjmQCKgzupTYdDhd+gzvtz/88=";
> -  };
> +{ cmake, fetchFromGitHub, fetchFromGitLab, libGL, stdenv, xorg, fetchpatch, SDL2
> +, glm, spdlog, cereal_1_3_2, eigen, glfw, lib, fetchPypi, python3Packages
> +, python3 }:

nit: unnecessary, let's keep the git blame clean
