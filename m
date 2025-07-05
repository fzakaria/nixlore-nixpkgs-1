From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Sat, 05 Jul 2025 14:55:47 +0000
Message-ID: <420916.rc2187349975@nixpkgs.nixlore.dev>
In-Reply-To: <420916.rc2187260917@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev> <420916.rc2187260917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#discussion_r2187349975
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -1,6 +1,7 @@
>  {
>    buildPythonPackage,
>    lib,
> +  stdenv,

No, removed.
