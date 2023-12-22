From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Fri, 22 Dec 2023 13:20:12 +0000
Message-ID: <275820.rc1435051124@nixpkgs.nixlore.dev>
In-Reply-To: <275820.rc1434329029@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.rc1434329029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1435051124
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aemu/package.nix b/pkgs/by-name/ae/aemu/package.nix
> @@ -0,0 +1,28 @@
> +{ clangStdenv
> +, fetchFromGitiles
> +, cmake
> +, lib
> +}:
> +
> +clangStdenv.mkDerivation {

*Update* looks like it now also builds with gcc.
