From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Wed, 03 Apr 2024 23:18:28 +0000
Message-ID: <300313.rc1550637341@nixpkgs.nixlore.dev>
In-Reply-To: <300313@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1550637341
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/libtensorflow.nix b/pkgs/servers/photoprism/libtensorflow.nix
> @@ -80,7 +80,10 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> +    # until nixos search supports meta.repository, these attributes will stay
> +    # duplicated.
>      homepage = "https://dl.photoprism.app/tensorflow/";
> +    repository = "https://dl.photoprism.app/tensorflow/";

does not seem required. i am not sure how to reach this attribute through photoprism
