From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mongodb: add support for mongodb-ce package
Date: Tue, 21 Jan 2025 16:51:44 +0000
Message-ID: <375587.rc1924069716@nixpkgs.nixlore.dev>
In-Reply-To: <375587.patch.d223d3f15d6b@nixpkgs.nixlore.dev>
References: <375587@nixpkgs.nixlore.dev> <375587.patch.d223d3f15d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375587#discussion_r1924069716
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
> @@ -125,7 +139,7 @@ in
>      };
>      users.groups.mongodb = lib.mkIf (cfg.user == "mongodb") { };
>  
> -    environment.systemPackages = [ mongodb ];
> +    environment.systemPackages = [ mongosh ];

I don't think `mongosh` should be added in here.
