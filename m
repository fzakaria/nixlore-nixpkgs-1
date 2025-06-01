From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 21:51:47 +0000
Message-ID: <408421.rc2119631911@nixpkgs.nixlore.dev>
In-Reply-To: <408421.rc2119603745@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.rc2119603745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119631911
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dsnet.nix b/nixos/modules/services/networking/dsnet.nix
> @@ -0,0 +1,364 @@
> [...]
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = (pkgs.callPackage ./dsnet.nix { });
> +      description = "The dsnet package to use.";
> +    };
> +
> +    settings = lib.mkOption {

That's what `freeformType` does, yes.
