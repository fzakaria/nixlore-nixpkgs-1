From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Thu, 21 Dec 2023 16:11:57 +0000
Message-ID: <275820.rc1434261920@nixpkgs.nixlore.dev>
In-Reply-To: <275820.patch.a99a9a52eb56@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.patch.a99a9a52eb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1434261920
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfxstream/package.nix b/pkgs/by-name/gf/gfxstream/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +, lib
> +, vulkan-loader
> +}:
> +
> +clangStdenv.mkDerivation {
> +  pname = "gfxstream";
> +  version = "unstable-2023-12-19";
> +  src = fetchgit {

fetchFromGitiles
