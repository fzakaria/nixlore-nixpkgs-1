From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-nord: init at unstable-2021-07-27, fcitx5-material-color: init at 0.2.1
Date: Wed, 25 Oct 2023 11:55:06 +0000
Message-ID: <263319.rc1371614119@nixpkgs.nixlore.dev>
In-Reply-To: <263319.patch.8a9d735e425f@nixpkgs.nixlore.dev>
References: <263319@nixpkgs.nixlore.dev> <263319.patch.8a9d735e425f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263319#discussion_r1371614119
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-material-color/package.nix b/pkgs/by-name/fc/fcitx5-material-color/package.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

Here is a little suggestion, to use `finalAttrs` pattern instead.

+ [Historical Discussion](https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293)
+ [Documentation](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes)
+ [Implementation Example](https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe)
