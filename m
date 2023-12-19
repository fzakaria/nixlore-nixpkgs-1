From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snmpd: init
Date: Tue, 19 Dec 2023 16:55:27 +0000
Message-ID: <271481.rc1431695016@nixpkgs.nixlore.dev>
In-Reply-To: <271481.rc1412831886@nixpkgs.nixlore.dev>
References: <271481@nixpkgs.nixlore.dev> <271481.rc1412831886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271481#discussion_r1431695016
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/snmpd.nix b/nixos/modules/services/monitoring/snmpd.nix
> @@ -0,0 +1,60 @@
> [...]
> +    };
> +
> +    configFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = lib.mdDoc ''
> +        Path to the snmpd.conf file.
> +      '';
> +    };

@SuperSandro2000 , I could try adding environment variables support if you think it would be a good idea, however I would appreciate an example service which implements this.

In the meantime, I've just pushed another change, to add myself as the service maintainer.
