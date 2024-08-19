From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Mon, 19 Aug 2024 22:25:04 +0000
Message-ID: <335653.rc1722448143@nixpkgs.nixlore.dev>
In-Reply-To: <335653.patch.a2c91ba68e7a@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev> <335653.patch.a2c91ba68e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#discussion_r1722448143
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,94 @@
> [...]
> +        type = types.bool;
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.lubelogger = {
> +      description = "Lubeloger is a self-hosted vehicle maintenance and fuel mileage tracker";

```suggestion
      description = "Lubelogger is a self-hosted vehicle maintenance and fuel mileage tracker";
```
a small typo
