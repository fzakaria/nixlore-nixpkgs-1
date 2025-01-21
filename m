From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.jax: 0.4.38 -> 0.5.0
Date: Tue, 21 Jan 2025 04:11:43 +0000
Message-ID: <374810.rc1923044915@nixpkgs.nixlore.dev>
In-Reply-To: <374810.patch.cf23a4de6652@nixpkgs.nixlore.dev>
References: <374810@nixpkgs.nixlore.dev> <374810.patch.cf23a4de6652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374810#discussion_r1923044915
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
> @@ -33,7 +33,7 @@ let
>    srcs = {
>      "x86_64-linux" = fetchurl {
>        url = "https://storage.googleapis.com/jax-releases/cuda12_plugin/jax_cuda12_pjrt-${version}-py3-none-manylinux2014_x86_64.whl";
> -      hash = "sha256-g75MWfvPMAd6YAhdmOfVncc4sckeDWKOSsF3n94VrCs=";
> +      hash = "sha256-0jgzwbiF2WwnZAAOlQUvK1gnx31JLqaPZ+kDoTJlbbs=";
>      };
>      "aarch64-linux" = fetchurl {
>        url = "https://storage.googleapis.com/jax-releases/cuda12_plugin/jax_cuda12_pjrt-${version}-py3-none-manylinux2014_aarch64.whl";

Missing a `"sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="` to `""` change here.

(though I'm not sure why you're changing the empty hashes in the first place.)
