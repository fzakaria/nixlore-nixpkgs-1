From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter-alia: init at 0-unstable-2024-01-12
Date: Mon, 07 Apr 2025 20:29:52 +0000
Message-ID: <396746.rc2031964011@nixpkgs.nixlore.dev>
In-Reply-To: <396746.patch.5bb820b071dc@nixpkgs.nixlore.dev>
References: <396746@nixpkgs.nixlore.dev> <396746.patch.5bb820b071dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396746#discussion_r2031964011
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inter-alia/package.nix b/pkgs/by-name/in/inter-alia/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation (_: {

if you not using the finalAttrs you can remove this
```suggestion
stdenv.mkDerivation {
```
