From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenergy: init at 0-unstable-2024-10-10
Date: Thu, 13 Jun 2024 16:54:53 +0000
Message-ID: <297598.rc1638551285@nixpkgs.nixlore.dev>
In-Reply-To: <297598.patch.b78661a7c167@nixpkgs.nixlore.dev>
References: <297598@nixpkgs.nixlore.dev> <297598.patch.b78661a7c167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297598#discussion_r1638551285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenergy/default.nix b/pkgs/os-specific/linux/zenergy/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, kmod }:
> +
> +let
> +  kernelDirectory = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
> +  version = "a3e124477ee8197015481156b90100d49fa3cd84";
> +in
> +stdenv.mkDerivation {
> +  inherit version;

Please use the unstable version format. See contributing guide for details.
