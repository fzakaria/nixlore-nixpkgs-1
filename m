From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgsl-analyzer: 0.9.8 -> 2025-04-04
Date: Fri, 02 May 2025 16:26:10 +0000
Message-ID: <401093.rc2071860221@nixpkgs.nixlore.dev>
In-Reply-To: <401093.patch.83df0ca14bad@nixpkgs.nixlore.dev>
References: <401093@nixpkgs.nixlore.dev> <401093.patch.83df0ca14bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401093#discussion_r2071860221
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgsl-analyzer/package.nix b/pkgs/by-name/wg/wgsl-analyzer/package.nix
> @@ -2,21 +2,22 @@
>    lib,
>    fetchFromGitHub,
>    rustPlatform,
> +  nix-update-script,
>  }:
>  
>  rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
