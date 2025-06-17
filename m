From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Tue, 17 Jun 2025 20:00:36 +0000
Message-ID: <417630.rc2153065432@nixpkgs.nixlore.dev>
In-Reply-To: <417630.r2936907793@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.r2936907793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2153065432
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr/package.nix b/pkgs/by-name/st/structurizr/package.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchurl, unzip, jre }:
> +
> +stdenv.mkDerivation rec {

rec -> finalAttrs
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
