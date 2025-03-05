From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Wed, 05 Mar 2025 09:53:54 +0000
Message-ID: <375328.rc1981064519@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1980853354@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1980853354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1981064519
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,65 @@
> +{
> +  stdenv,
> +  fetchFromGitea,
> +  makeWrapper,
> +  writeShellApplication,
> +  python3Packages,
> +  lib,
> +  unstableGitUpdater,

done 
(just curious: is this actually part of the contributors guidelines?)
