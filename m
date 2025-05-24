From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arq: init at 7.35.1
Date: Sat, 24 May 2025 13:31:31 +0000
Message-ID: <410408.rc2105822306@nixpkgs.nixlore.dev>
In-Reply-To: <410408.patch.890bc4af2783@nixpkgs.nixlore.dev>
References: <410408@nixpkgs.nixlore.dev> <410408.patch.890bc4af2783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410408#discussion_r2105822306
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arq/package.nix b/pkgs/by-name/ar/arq/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  cpio,
> +  xar,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
