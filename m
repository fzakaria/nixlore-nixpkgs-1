From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Fri, 17 Jan 2025 21:34:49 +0000
Message-ID: <371977.rc1920790414@nixpkgs.nixlore.dev>
In-Reply-To: <371977.rc1920767460@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev> <371977.rc1920767460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#discussion_r1920790414
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
> @@ -1,21 +1,21 @@
> [...]
>    rustPlatform,
>    pkg-config,
>    gtk3,
>    gtk-layer-shell,
>  }:
> -
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage {

Related resource: https://github.com/NixOS/nixpkgs/issues/103997
