From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-grub-theme: init at 0.3.0
Date: Fri, 06 Dec 2024 02:15:49 +0000
Message-ID: <361311.rc1872473181@nixpkgs.nixlore.dev>
In-Reply-To: <361311.rc1872399439@nixpkgs.nixlore.dev>
References: <361311@nixpkgs.nixlore.dev> <361311.rc1872399439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361311#discussion_r1872473181
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimal-grub-theme/package.nix b/pkgs/by-name/mi/minimal-grub-theme/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Done
