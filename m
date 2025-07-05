From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Sat, 05 Jul 2025 13:26:41 +0000
Message-ID: <420916.rc2187260917@nixpkgs.nixlore.dev>
In-Reply-To: <420916.patch.50044f22b7a9@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev> <420916.patch.50044f22b7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#discussion_r2187260917
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -1,6 +1,7 @@
>  {
>    buildPythonPackage,
>    lib,
> +  stdenv,

Are you using `stdenv` anywhere in this derivation?
