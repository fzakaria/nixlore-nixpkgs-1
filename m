From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycelium: 0.5.2 -> 0.5.3
Date: Fri, 07 Jun 2024 13:48:14 +0000
Message-ID: <317979.rc1631248137@nixpkgs.nixlore.dev>
In-Reply-To: <317979.rc1631222066@nixpkgs.nixlore.dev>
References: <317979@nixpkgs.nixlore.dev> <317979.rc1631222066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317979#discussion_r1631248137
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mycelium/package.nix b/pkgs/by-name/my/mycelium/package.nix
> @@ -8,19 +8,21 @@
> [...]
> +    hash = "sha256-nyHHuwOHaIh8WCxaQb7QoTReV09ydhHLYwEVHQg2Hek=";
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;
>      outputHashes = {
> -      "tun-0.6.1" = "sha256-DelNPCOWvVSMS2BNGA2Gw/Mn9c7RdFNR21/jo1xf+xk=";
> +      "tun-0.6.1" = "sha256-tJx/qRwPcZOAfxyjZUHKLKsLu+loltVUOCP8IzWMryM=";

The git rev in Cargo.toml changed but the version didn't... You can see the hash change in the diff of Cargo.toml.
