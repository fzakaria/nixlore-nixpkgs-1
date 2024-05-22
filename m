From: "dbalan" <dbalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boto,botocore: 1.34.58 -> 1.34.109; awscli 1.32.58 -> 1.32.109
Date: Wed, 22 May 2024 08:59:26 +0000
Message-ID: <313488.rc1609575739@nixpkgs.nixlore.dev>
In-Reply-To: <313488.rc1609170309@nixpkgs.nixlore.dev>
References: <313488@nixpkgs.nixlore.dev> <313488.rc1609170309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313488#discussion_r1609575739
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "boto3";
> -  version = "1.34.58"; # N.B: if you change this, change botocore and awscli to a matching version
> +  version = "1.34.109"; # N.B: if you change this, change botocore and awscli to a matching version

@natsukium updated the change.
