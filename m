From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Thu, 02 May 2024 14:17:29 +0000
Message-ID: <307683.rc1587718552@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1587718552
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, cmake
> +, libGLU
> +, fetchFromGitHub

I'm terribly sorry, @RobWalt, I wasn't aware that there has been a change in preference in regards to where the comma should be placed. ☹️ Running the formula through `nix run github:NixOS/nixfmt` gives the following changes:
```suggestion
{
  lib,
  stdenv,
  cmake,
  libGLU,
  fetchFromGitHub,
```
