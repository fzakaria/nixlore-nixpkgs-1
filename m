From: "mrkline" <mrkline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] nixos/snapper: Add peristentTimer option to config
Date: Thu, 23 May 2024 21:26:48 +0000
Message-ID: <312549.rc1612323795@nixpkgs.nixlore.dev>
In-Reply-To: <312549.rc1608179235@nixpkgs.nixlore.dev>
References: <312549@nixpkgs.nixlore.dev> <312549.rc1608179235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312549#discussion_r1612323795
X-GitHub-Login: mrkline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -103,6 +103,18 @@ in
> [...]
>      };
>  
> +    persistentTimer = mkOption {
> +      default = false;
> +      type = types.bool;
> +      example = true;
> +      description = ''
> +        Set the `persistentTimer` option for the

Addressed with https://github.com/NixOS/nixpkgs/pull/314099
