From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Mon, 20 Nov 2023 20:35:14 +0000
Message-ID: <268746.rc1399721645@nixpkgs.nixlore.dev>
In-Reply-To: <268746.patch.643464269f67@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.patch.643464269f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1399721645
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -1,5 +1,12 @@
>  { stdenv, lib, fetchFromGitHub, fetchpatch, buildPythonPackage, python,
> -  config, cudaSupport ? config.cudaSupport, cudaPackages, magma,
> +  config, cudaSupport ? config.cudaSupport, cudaPackages,

similar comment here re `cudaSupport` and `rocmSupport`... IIUC the pytorch build inherits the same constraints as magma?
