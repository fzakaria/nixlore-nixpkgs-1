From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keymapper: init module
Date: Mon, 22 Jul 2024 10:16:46 +0000
Message-ID: <328921.rc1686318623@nixpkgs.nixlore.dev>
In-Reply-To: <328921.patch.39f03953fc16@nixpkgs.nixlore.dev>
References: <328921@nixpkgs.nixlore.dev> <328921.patch.39f03953fc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328921#discussion_r1686318623
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keymapper.nix b/nixos/modules/services/hardware/keymapper.nix
> @@ -0,0 +1,242 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +in
> +{
> +  options.services.keymapper = {
> +    enable = lib.mkEnableOption null // {

replace null with `"keymapper"`, to generate documentation correctly
