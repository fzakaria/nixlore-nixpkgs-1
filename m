From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs-cluster: init
Date: Wed, 13 Mar 2024 07:49:20 +0000
Message-ID: <292290.rc1522689236@nixpkgs.nixlore.dev>
In-Reply-To: <292290.rc1514415731@nixpkgs.nixlore.dev>
References: <292290@nixpkgs.nixlore.dev> <292290.rc1514415731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292290#discussion_r1522689236
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,133 @@
> [...]
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "ipfs";
> +        description = "Group under which the ipfs-cluster daemon runs.";
> +      };
> +

It is created by `services.kubo` as this requires `ipfs` daemon. The assertion was added because of it.
