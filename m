From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] alterware: init at 0.10.2
Date: Sun, 23 Mar 2025 04:05:46 +0000
Message-ID: <391588.rc2009006058@nixpkgs.nixlore.dev>
In-Reply-To: <391588.r2708437548@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev> <391588.r2708437548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588#discussion_r2009006058
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alterware/package.nix b/pkgs/by-name/al/alterware/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  perl,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
