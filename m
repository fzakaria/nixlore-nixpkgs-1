From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vaultwarden: drop outdated ownership requirements for environmentFile
Date: Wed, 24 Apr 2024 13:14:16 +0000
Message-ID: <304825.rc1577864520@nixpkgs.nixlore.dev>
In-Reply-To: <304825.patch.b219496a2527@nixpkgs.nixlore.dev>
References: <304825@nixpkgs.nixlore.dev> <304825.patch.b219496a2527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304825#discussion_r1577864520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -131,21 +131,15 @@ in {
> [...]
> +        should be passed to the service without adding them to the world-readable Nix store.
>  
>          Note that this file needs to be available on the host on which
>          `vaultwarden` is running.
>  
>          As a concrete example, to make the Admin UI available
>          (from which new users can be invited initially),
>          the secret {env}`ADMIN_TOKEN` needs to be defined as described

```suggestion
        As a concrete example, to make the Admin UI available (from which new users can be invited initially),
        the secret {env}`ADMIN_TOKEN` needs to be defined as described
```
