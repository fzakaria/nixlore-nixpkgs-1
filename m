From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suspicious-package: init at 4.6
Date: Thu, 17 Apr 2025 08:41:58 +0000
Message-ID: <371292.rc2048512094@nixpkgs.nixlore.dev>
In-Reply-To: <371292.rc1964584546@nixpkgs.nixlore.dev>
References: <371292@nixpkgs.nixlore.dev> <371292.rc1964584546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371292#discussion_r2048512094
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suspicious-package/package.nix b/pkgs/by-name/su/suspicious-package/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  fetchurl,
> +  stdenv,

Normally I sort either by order of usage or by length, but here I just copied it from the `apparency` derivation (another app made by the same developer). And in the existing `apparency` derivation it was sorted like this.
