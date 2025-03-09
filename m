From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdq: init at 0.3.1
Date: Sun, 09 Mar 2025 21:16:26 +0000
Message-ID: <385510.rc1986422589@nixpkgs.nixlore.dev>
In-Reply-To: <385510.rc1986422005@nixpkgs.nixlore.dev>
References: <385510@nixpkgs.nixlore.dev> <385510.rc1986422005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385510#discussion_r1986422589
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdq/package.nix b/pkgs/by-name/md/mdq/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

I've been informed that the finalAttrs pattern increases eval times. Is that accurate?
