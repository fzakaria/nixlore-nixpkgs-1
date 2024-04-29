From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw-wayland-minecraft: update to glfw 3.4
Date: Mon, 29 Apr 2024 07:45:35 +0000
Message-ID: <306264.rc1582656035@nixpkgs.nixlore.dev>
In-Reply-To: <306264.rc1581748652@nixpkgs.nixlore.dev>
References: <306264@nixpkgs.nixlore.dev> <306264.rc1581748652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306264#discussion_r1582656035
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix b/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix
> @@ -1,64 +1,8 @@
> -{ stdenv, lib, fetchFromGitHub, fetchpatch2, cmake, extra-cmake-modules
> -, libGL, wayland, wayland-protocols, libxkbcommon, libdecor
> -}:
> -
> -stdenv.mkDerivation {
> -  version = "unstable-2023-06-01";
> +{ glfw }:
> +glfw.overrideAttrs (old: {

Hmm, I guess making it a package option of the original glfw is also a good way to do this!
