From: "nixf-tidy-review" <nixf-tidy-review@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geo-activity-playground: init and init several deps for it
Date: Sun, 28 Jul 2024 10:41:49 +0000
Message-ID: <277386.rc1694218356@nixpkgs.nixlore.dev>
In-Reply-To: <277386.patch.190468608c67@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev> <277386.patch.190468608c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386#discussion_r1694218356
X-GitHub-Login: nixf-tidy-review
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vl-convert/default.nix b/pkgs/development/python-modules/vl-convert/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  cmakeMinimal,
> +  protobuf,
> +  fetchurl,
> +  stdenv,

definition `stdenv` is not used
