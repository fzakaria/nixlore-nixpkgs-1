From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snmpd: init
Date: Mon, 04 Dec 2023 01:32:35 +0000
Message-ID: <271481.rc1413283596@nixpkgs.nixlore.dev>
In-Reply-To: <271481.rc1412831886@nixpkgs.nixlore.dev>
References: <271481@nixpkgs.nixlore.dev> <271481.rc1412831886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271481#discussion_r1413283596
X-GitHub-Login: SuperSandro2000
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

Can the secrets not being loaded via envs or so? I mean we could work around this but just throwing the entire file into sops or so is indeed easier.
