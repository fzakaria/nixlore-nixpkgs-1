From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rusty rain
Date: Fri, 28 Mar 2025 00:04:14 +0000
Message-ID: <393284.rc2017739628@nixpkgs.nixlore.dev>
In-Reply-To: <393284.patch.7d5364bc2e11@nixpkgs.nixlore.dev>
References: <393284@nixpkgs.nixlore.dev> <393284.patch.7d5364bc2e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393284#discussion_r2017739628
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rusty-rain/package.nix b/pkgs/by-name/ru/rusty-rain/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
