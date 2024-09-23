From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 11:17:51 +0000
Message-ID: <336849.rc1771220277@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1771204678@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1771204678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771220277
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,190 @@
> [...]
> +          This path can contain multiple wildcards, but has to resolve to
> +          exactly one result.
> +        '';
> +      };
> +      pidParams = {
> +        setPoint = lib.mkOption {
> +          type = lib.types.ints.unsigned;
> +          description = "Set point of the controller in °C";

In control theory the set point is the value that should be reached by the system. Same goes for the term-gains K_*.
