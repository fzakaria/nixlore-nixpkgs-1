From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Wed, 17 Jan 2024 13:51:05 +0000
Message-ID: <275195.rc1455616783@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1451550147@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1451550147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1455616783
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -24,13 +26,19 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [ glfw numpy ];
> +  propagatedBuildInputs = [
> +    absl-py
> +    etils
> +    glfw
> +    numpy
> +    pyopengl
> +  ];

You have to request access to be able to use it.
https://nix-community.org/community-builder/
I am the maintainer for a nix-community project so I mainly use it to test that it builds fine on all architectures (`x86_64-darwin`, `aarch64-darwin`, `x86_64-linux` and `aarch64-linux`).
