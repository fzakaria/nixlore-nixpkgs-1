From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.firebase-admin: test fixes
Date: Thu, 22 May 2025 08:10:29 +0000
Message-ID: <407774.rc2101922941@nixpkgs.nixlore.dev>
In-Reply-To: <407774.patch.06ac85fdd2e4@nixpkgs.nixlore.dev>
References: <407774@nixpkgs.nixlore.dev> <407774.patch.06ac85fdd2e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407774#discussion_r2101922941
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firebase-admin/default.nix b/pkgs/development/python-modules/firebase-admin/default.nix
> @@ -1,10 +1,9 @@
>  {
>    lib,
> -  stdenv,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  stdenv,

I would leave `stdenv` at the top.
