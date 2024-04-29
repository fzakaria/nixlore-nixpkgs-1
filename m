From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] overwitch, nixos/overwitch: init at 1.0
Date: Mon, 29 Apr 2024 23:49:41 +0000
Message-ID: <269278.rc1583947503@nixpkgs.nixlore.dev>
In-Reply-To: <269278.patch.511d865ec744@nixpkgs.nixlore.dev>
References: <269278@nixpkgs.nixlore.dev> <269278.patch.511d865ec744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269278#discussion_r1583947503
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/overwitch.nix b/nixos/modules/programs/overwitch.nix
> @@ -0,0 +1,35 @@
> [...]
> +      type = types.bool;
> +      default = true;
> +      description = lib.mdDoc "Whether to enable the overwitch GUI application.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ overwitch  ];

nit: extra whitespace
```suggestion
    environment.systemPackages = [ overwitch ];
```
