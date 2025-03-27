From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Thu, 27 Mar 2025 09:09:53 +0000
Message-ID: <392817.rc2016020723@nixpkgs.nixlore.dev>
In-Reply-To: <392817.patch.eb6c20ddb42f@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev> <392817.patch.eb6c20ddb42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#discussion_r2016020723
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bitbox-bridge.nix b/nixos/modules/services/hardware/bitbox-bridge.nix
> @@ -0,0 +1,77 @@
> [...]
> +    services.bitbox-bridge = {
> +      enable = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Enable Bitbox bridge daemon, for use with Bitbox hardware wallets.
> +        '';
> +      };

```suggestion
      enable = lib.mkEnableOption "Bitbox bridge daemon, for use with Bitbox hardware wallets";
```
