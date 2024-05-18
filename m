From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wildcard: init at 0.3.3
Date: Sat, 18 May 2024 09:37:41 +0000
Message-ID: <312389.rc1605733976@nixpkgs.nixlore.dev>
In-Reply-To: <312389.rc1605674853@nixpkgs.nixlore.dev>
References: <312389@nixpkgs.nixlore.dev> <312389.rc1605674853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312389#discussion_r1605733976
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wildcard/package.nix b/pkgs/by-name/wi/wildcard/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "World";
> +    repo = "Wildcard";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-jOv0l1vnfDePWF7SAbsBFipPAONliPdc47xj79BJ+rc=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;

Added it.
