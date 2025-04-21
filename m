From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add nixpkgs-help
Date: Mon, 21 Apr 2025 22:51:23 +0000
Message-ID: <400381.rc2053080563@nixpkgs.nixlore.dev>
In-Reply-To: <400381.rc2052909122@nixpkgs.nixlore.dev>
References: <400381@nixpkgs.nixlore.dev> <400381.rc2052909122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400381#discussion_r2053080563
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -353,8 +384,17 @@ in
>          '';
>        };
>  
> -    };
> +      nixpkgs.enable = mkOption {
> +        type = types.bool;
> +        default = true;

Oops, this was supposed to default to `false`.
