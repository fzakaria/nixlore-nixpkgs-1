From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Wed, 08 May 2024 16:48:13 +0000
Message-ID: <310112.rc1594330106@nixpkgs.nixlore.dev>
In-Reply-To: <310112@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#discussion_r1594330106
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix
> @@ -1,4 +1,4 @@
> -{ lib, fetchFromGitHub, buildDunePackage, defaultVersion ? "0.16.0" }:
> +{ lib, fetchFromGitHub, buildDunePackage, defaultVersion ? "0.17.0" }:

This is a non-starter. We must add the new version of Jane Street packages.
