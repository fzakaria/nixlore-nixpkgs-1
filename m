From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gossip: add missing wayland-scanner dependency
Date: Sun, 08 Sep 2024 02:51:49 +0000
Message-ID: <339552.rc1749048404@nixpkgs.nixlore.dev>
In-Reply-To: <339552.patch.7ea5443a0f84@nixpkgs.nixlore.dev>
References: <339552@nixpkgs.nixlore.dev> <339552.patch.7ea5443a0f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339552#discussion_r1749048404
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
> @@ -54,6 +55,7 @@ rustPlatform.buildRustPackage rec {
>      git
>      pkg-config
>      rustPlatform.bindgenHook
> +    wayland-scanner

This should be in `stdenv.isLinux` following the same pattern below.
