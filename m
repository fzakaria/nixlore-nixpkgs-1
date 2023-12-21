From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Thu, 21 Dec 2023 16:12:12 +0000
Message-ID: <275820.rc1434262159@nixpkgs.nixlore.dev>
In-Reply-To: <275820.patch.942a2da2ad93@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.patch.942a2da2ad93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1434262159
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aemu/package.nix b/pkgs/by-name/ae/aemu/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +, cmake
> +, lib
> +}:
> +
> +clangStdenv.mkDerivation {
> +  pname = "aemu";
> +  version = "unstable-2023-08-31";
> +  src = fetchgit {

fetchFromGitiles
