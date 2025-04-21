From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeus-cli: init at 1.6.7
Date: Mon, 21 Apr 2025 21:23:52 +0000
Message-ID: <383699.rc2053014179@nixpkgs.nixlore.dev>
In-Reply-To: <383699.rc2053008709@nixpkgs.nixlore.dev>
References: <383699@nixpkgs.nixlore.dev> <383699.rc2053008709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383699#discussion_r2053014179
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeus-cli/package.nix b/pkgs/by-name/ze/zeus-cli/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  fetchzip,
> +  buildNpmPackage,
> +  makeWrapper,
> +  nodejs,
> +}:
> +buildNpmPackage rec {

has had support for a while https://github.com/NixOS/nixpkgs/pull/390099
