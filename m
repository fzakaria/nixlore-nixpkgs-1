From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] owmods-cli: Add mono wrap and fix man pages install
Date: Wed, 20 Mar 2024 17:49:20 +0000
Message-ID: <294409.rc1532545079@nixpkgs.nixlore.dev>
In-Reply-To: <294409.rc1531805715@nixpkgs.nixlore.dev>
References: <294409@nixpkgs.nixlore.dev> <294409.rc1531805715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294409#discussion_r1532545079
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/owmods-cli/default.nix b/pkgs/games/owmods-cli/default.nix
> @@ -6,30 +6,36 @@
> [...]
>      repo = "ow-mod-man";
>      rev = "cli_v${version}";
> -    hash = "sha256-AfqpLL3cGZLKW5/BE6SaBe4S8GzYM2GKUZU8mFH5uX4=";
> +    hash = "sha256-JCPuKGO0pbhQaNmZUcZ95EZbXubrjZnw0qJmKCGuAoQ=";
>    };
>  
> -  cargoHash = "sha256-PhdfpiUgeOB13ROgzPBYM+sBLGMP+RtV9j9ebo8PpJU=";
> +  doCheck = false;

Not really sure why it was set to false to be honest, but allowing it to be true isn't resulting in any issues, so I guess there isn't a problem in removing that line.
