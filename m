From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Tue, 30 Apr 2024 20:42:12 +0000
Message-ID: <307683.rc1585502727@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1585502727
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  stdenv,
> +  cmake,
> +  libGL,
> +  libGLU,
> +  fetchFromGitHub,

From what I've seen there is a preference to format arguments as follows:

```suggestion
{ lib
, stdenv
, cmake
, libGL
, libGLU
, fetchFromGitHub
```
