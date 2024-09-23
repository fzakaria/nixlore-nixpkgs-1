From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 11:19:10 +0000
Message-ID: <336849.rc1771221867@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1771204678@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1771204678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771221867
X-GitHub-Login: SigmaSquadron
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

Ah, then it should be obvious to users. Just add the period and keep `Set` then.
