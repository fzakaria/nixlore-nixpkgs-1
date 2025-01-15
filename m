From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 15 Jan 2025 20:21:11 +0000
Message-ID: <369283.rc1917285015@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1917285015
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  yq-go,
> +}:
> +{

Above this line, add in documentation for `buildTypstPackage`. For a reference, see `replaceVars` for a "worked example" of how to document such a function.

https://github.com/NixOS/nixpkgs/blob/f4120b8ab4abd21b8f0c3002e3ed22869ed2c646/pkgs/build-support/replace-vars/default.nix#L3-L35
