From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Sun, 03 Mar 2024 06:14:21 +0000
Message-ID: <292851.rc1510181039@nixpkgs.nixlore.dev>
In-Reply-To: <292851.patch.5954b49408b6@nixpkgs.nixlore.dev>
References: <292851@nixpkgs.nixlore.dev> <292851.patch.5954b49408b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292851#discussion_r1510181039
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -58,6 +58,14 @@ in {
>        example = "/var/backup/vaultwarden";
>      };
>  
> +    stateDir = mkOption {
> +      type = str;
> +      default = "/var/lib/bitwarden_rs";
> +      description = lib.mdDoc ''
> +        The directury in which vaultwarden will keep its state.

Typo
