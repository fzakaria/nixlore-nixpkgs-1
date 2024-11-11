From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmp: init at 1.1.1
Date: Mon, 11 Nov 2024 13:06:29 +0000
Message-ID: <329351.rc1836644354@nixpkgs.nixlore.dev>
In-Reply-To: <329351.rc1835773407@nixpkgs.nixlore.dev>
References: <329351@nixpkgs.nixlore.dev> <329351.rc1835773407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329351#discussion_r1836644354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmp/package.nix b/pkgs/by-name/cb/cbmp/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +
> +buildNpmPackage rec {

I don't think this applies here.
