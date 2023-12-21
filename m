From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Thu, 21 Dec 2023 16:11:28 +0000
Message-ID: <275820.rc1434261451@nixpkgs.nixlore.dev>
In-Reply-To: <275820.patch.00caf7cc3104@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.patch.00caf7cc3104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1434261451
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix b/pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +, gfxstream
> +, libdrm
> +, lib
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "rutabaga_gfx_ffi";
> +  version = "unstable-2023-12-20";

Why not the released version?
