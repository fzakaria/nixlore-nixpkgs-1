From: "dragospe" <dragospe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.accelerate: overrideCabal from GH
Date: Fri, 25 Apr 2025 09:09:53 +0000
Message-ID: <401552.rc2059863377@nixpkgs.nixlore.dev>
In-Reply-To: <401552.rc2059776377@nixpkgs.nixlore.dev>
References: <401552@nixpkgs.nixlore.dev> <401552.rc2059776377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401552#discussion_r2059863377
X-GitHub-Login: dragospe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -20,6 +20,30 @@ with haskellLib;
> [...]
> +      (addBuildDepends [
> +        self.double-conversion
> +        self.formatting
> +        self.microlens
> +      ])
> +
> +      (overrideCabal (drv: {
> +        version = "unstable-1.3.0.0";

Done.
