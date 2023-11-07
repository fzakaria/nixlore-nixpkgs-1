From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Tue, 07 Nov 2023 19:23:23 +0000
Message-ID: <266099.rc1385448454@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.e4346914e19f@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.e4346914e19f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1385448454
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glfw/default.nix b/pkgs/development/python-modules/glfw/default.nix
> @@ -1,9 +1,4 @@
> -{ lib
> -, buildPythonPackage
> -, fetchFromGitHub
> -, glfw3
> -, pythonOlder
> -}:
> +{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, glfw3, pythonOlder }:

nit: unnecessary, let's keep the git blame clean
