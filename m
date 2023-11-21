From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add prometheus-mongodb-exporter
Date: Tue, 21 Nov 2023 16:41:31 +0000
Message-ID: <268991.rc1400879047@nixpkgs.nixlore.dev>
In-Reply-To: <268991.patch.b46ec2c40f10@nixpkgs.nixlore.dev>
References: <268991@nixpkgs.nixlore.dev> <268991.patch.b46ec2c40f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268991#discussion_r1400879047
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mongodb.nix b/nixos/modules/services/monitoring/prometheus/exporters/mongodb.nix
> @@ -0,0 +1,71 @@
> [...]
> +      example = [ "db1.coll1" "db2" ];
> +      description = lib.mdDoc ''
> +        List of comma separared databases.collections to get $collStats
> +      '';
> +    };
> +    indexStats = mkOption {
> +      type = types.listOf types.str;
> +      default = [ "test" ];

Same here.
