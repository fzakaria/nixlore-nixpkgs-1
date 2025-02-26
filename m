From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnoise: init at 0-unstable-2024-09-01
Date: Wed, 26 Feb 2025 16:57:03 +0000
Message-ID: <385306.rc1971981291@nixpkgs.nixlore.dev>
In-Reply-To: <385306.patch.4ed5ef36b99a@nixpkgs.nixlore.dev>
References: <385306@nixpkgs.nixlore.dev> <385306.patch.4ed5ef36b99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385306#discussion_r1971981291
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnoise/package.nix b/pkgs/by-name/li/libnoise/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
