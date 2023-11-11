From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Sat, 11 Nov 2023 11:55:31 +0000
Message-ID: <266099.rc1390213224@nixpkgs.nixlore.dev>
In-Reply-To: <266099.rc1387391940@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.rc1387391940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1390213224
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -1,122 +1,179 @@
> [...]
>    buildInputs = [
> -    libGL
> -    xorg.libX11
> -    xorg.libXcursor
> -    xorg.libXext
> -    xorg.libXi
> -    xorg.libXinerama
> -    xorg.libXrandr

No longer necessary, at least for `bin/simulate`. Everything seems to go through GLFW.
