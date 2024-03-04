From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 16.0.0 -> 17.0.1
Date: Mon, 04 Mar 2024 11:08:47 +0000
Message-ID: <291572.rc1510988669@nixpkgs.nixlore.dev>
In-Reply-To: <291572.rc1510293903@nixpkgs.nixlore.dev>
References: <291572@nixpkgs.nixlore.dev> <291572.rc1510293903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291572#discussion_r1510988669
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -84,6 +87,7 @@ stdenv.mkDerivation rec {
>      libjpeg
>      eigen
>      openblas
> +    flatbuffers

Thanks @symphorien. Moved flatbuffers to `nativeBuildInputs` and set `strictDeps=true`. Tests pass for me locally.
