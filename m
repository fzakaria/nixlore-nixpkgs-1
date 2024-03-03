From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: cleanup maintainers, nixos/vaultwarden: drop aliases
Date: Sun, 03 Mar 2024 22:59:50 +0000
Message-ID: <292854.rc1510420531@nixpkgs.nixlore.dev>
In-Reply-To: <292854.patch.06a63712471c@nixpkgs.nixlore.dev>
References: <292854@nixpkgs.nixlore.dev> <292854.patch.06a63712471c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292854#discussion_r1510420531
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -240,6 +237,9 @@ in {
> [...]
>    };
>  
> -  # uses attributes of the linked package
> -  meta.buildDocsInSandbox = false;
> +  meta = {
> +    # uses attributes of the linked package
> +    buildDocsInSandbox = false;
> +    maintainers = with lib.maintainers; [ SuperSandro2000 ];

feel free to also add me here
