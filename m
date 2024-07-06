From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-memory-allocator: init at 3.1.0
Date: Sat, 06 Jul 2024 14:48:16 +0000
Message-ID: <325046.rc1667377566@nixpkgs.nixlore.dev>
In-Reply-To: <325046.patch.37b4e1608531@nixpkgs.nixlore.dev>
References: <325046@nixpkgs.nixlore.dev> <325046.patch.37b4e1608531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325046#discussion_r1667377566
X-GitHub-Login: AndersonTorres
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

By looking at the output I have noticed this package produces only text files: a C header and a Cmake file.

Does it require C compiler?
