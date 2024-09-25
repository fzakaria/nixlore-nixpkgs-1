From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Wed, 25 Sep 2024 13:53:34 +0000
Message-ID: <342487.rc1775280305@nixpkgs.nixlore.dev>
In-Reply-To: <342487.rc1771121833@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.rc1771121833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1775280305
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  rustPlatform,
> +}:
> +let
> +  version = "0.2.3";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit version;
> +  pname = "rainfrog";

FWIW it’s actually quite common to do this especially for builders that don’t support `finalAttrs`, and the semantics are quite different.
