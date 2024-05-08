From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Wed, 08 May 2024 15:08:19 +0000
Message-ID: <308801.rc1594204829@nixpkgs.nixlore.dev>
In-Reply-To: <308801.patch.32bf051ba48d@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev> <308801.patch.32bf051ba48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#discussion_r1594204829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -4,52 +4,95 @@ let
> [...]
> -    '';
> +    enableNg = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = description ''
> +        `enableNg` enables an experimental implementation of
> +        `switch-to-configuration` with the goal of replacing the original
> +        implementation.

```suggestion
        Wether to use `switch-to-cofniguration-ng`, an experimental re-implementation of
        `switch-to-configuration`, with the goal of replacing the original.
```
