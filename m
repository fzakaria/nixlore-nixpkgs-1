From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket-bin: init at 8.16, maintainers: add dpk
Date: Tue, 04 Mar 2025 08:57:25 +0000
Message-ID: <386715.rc1978933397@nixpkgs.nixlore.dev>
In-Reply-To: <386715.rc1978120158@nixpkgs.nixlore.dev>
References: <386715@nixpkgs.nixlore.dev> <386715.rc1978120158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386715#discussion_r1978933397
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/bin.nix b/pkgs/development/interpreters/racket/bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  pkgs,
> +  undmg,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

This won’t work because of self-references to `version`
