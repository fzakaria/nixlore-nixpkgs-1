From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xee: init at 0.1.5
Date: Sat, 29 Mar 2025 20:42:38 +0000
Message-ID: <394358.rc2019979025@nixpkgs.nixlore.dev>
In-Reply-To: <394358.patch.440cfec75a7d@nixpkgs.nixlore.dev>
References: <394358@nixpkgs.nixlore.dev> <394358.patch.440cfec75a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394358#discussion_r2019979025
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xee/package.nix b/pkgs/by-name/xe/xee/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  writers,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
