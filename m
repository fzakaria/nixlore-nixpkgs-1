From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Thu, 15 May 2025 04:47:01 +0000
Message-ID: <407034.rc2090232590@nixpkgs.nixlore.dev>
In-Reply-To: <407034.patch.e0fd22c6fef3@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.patch.e0fd22c6fef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2090232590
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "drupal";
> +    tag = finalAttrs.version;
> +    hash = "sha256-jf28r44VDP9MzShoJMFD+6xSUcKBRGYJ1/ruQ3nGTRE=";
> +  };
> +
> +  vendorHash = "sha256-LUZTf/Zn8p+V2K1LjhvrgaGBiTcSmGRsG1t9vXUcbeY=";
> +  composerNoPlugins = false;
> +

Please add `nixostests` in Drupal now that it has a NixOS module. This should should be part of the last commit when adding the NixOS module.
