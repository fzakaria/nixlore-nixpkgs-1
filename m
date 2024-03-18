From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: init
Date: Mon, 18 Mar 2024 18:27:00 +0000
Message-ID: <294923.rc1529053109@nixpkgs.nixlore.dev>
In-Reply-To: <294923.rc1527634742@nixpkgs.nixlore.dev>
References: <294923@nixpkgs.nixlore.dev> <294923.rc1527634742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294923#discussion_r1529053109
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -0,0 +1,96 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = {
> +    warnings =
> +      if (!(cfg.clean.enable -> !config.nix.gc.automatic)) then [

Was suggested by @eclairevoyant before: https://github.com/NixOS/nixpkgs/pull/294923#discussion_r1519365725
