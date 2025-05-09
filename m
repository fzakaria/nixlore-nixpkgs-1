From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-redis: init at 0.4.1
Date: Fri, 09 May 2025 15:56:33 +0000
Message-ID: <405626.rc2081980430@nixpkgs.nixlore.dev>
In-Reply-To: <405626.patch.9a15303309de@nixpkgs.nixlore.dev>
References: <405626@nixpkgs.nixlore.dev> <405626.patch.9a15303309de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405626#discussion_r2081980430
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mini-redis/package.nix b/pkgs/by-name/mi/mini-redis/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchCrate,
> +  pkg-config,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
