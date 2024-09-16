From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 16 Sep 2024 09:49:23 +0000
Message-ID: <336849.rc1760842927@nixpkgs.nixlore.dev>
In-Reply-To: <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1760842927
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,185 @@
> [...]
> +    descr:
> +    lib.mkOption {
> +      type = lib.types.float;
> +      description = descr;
> +    }
> +  );
> +  heat_src =
> +    { ... }:

Please use camelCase `heatSrc` or `heatSource`.

Also, a simple attrset should be good here, you can just remove ` { ... }:`. (same for fan below)
