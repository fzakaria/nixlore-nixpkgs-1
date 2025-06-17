From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precious: init at 0.9.0
Date: Tue, 17 Jun 2025 03:48:36 +0000
Message-ID: <417404.rc2151261487@nixpkgs.nixlore.dev>
In-Reply-To: <417404.patch.e0b9903b79fa@nixpkgs.nixlore.dev>
References: <417404@nixpkgs.nixlore.dev> <417404.patch.e0b9903b79fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417404#discussion_r2151261487
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/precious/package.nix b/pkgs/by-name/pr/precious/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

`finalAttrs` would be better here because `version` is also used in `changelog`. Not a must though
