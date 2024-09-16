From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 16 Sep 2024 21:40:52 +0000
Message-ID: <336849.rc1761998089@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1761411956@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1761411956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1761998089
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,182 @@
> [...]
> +        default = 500;
> +        type = lib.types.int;
> +        description = "Interval between controller cycles.";
> +      };
> +      heat_srcs = lib.mkOption {
> +        type = lib.types.listOf (lib.types.submodule heatSource);
> +        description = "list of heat sources";
> +        example = ''

I just halved the length of the example. Is there some example of the limits search.nixos.org is able to display?
