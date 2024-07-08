From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-memory-allocator: init at 3.1.0
Date: Mon, 08 Jul 2024 15:20:03 +0000
Message-ID: <325046.rc1668841210@nixpkgs.nixlore.dev>
In-Reply-To: <325046.rc1667377566@nixpkgs.nixlore.dev>
References: <325046@nixpkgs.nixlore.dev> <325046.rc1667377566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325046#discussion_r1668841210
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-memory-allocator/package.nix b/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Patched. Unfortunately it looks like we can't submit this upstream because [the samples](https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator/blob/257138b8f5686ae84491a3df9f90a77d5660c3bd/src/CMakeLists.txt) require a compiler
