From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: Add rcon paremeters to NixOS module
Date: Wed, 06 Nov 2024 17:50:43 +0000
Message-ID: <352267.rc1831478946@nixpkgs.nixlore.dev>
In-Reply-To: <352267.patch.fb8fc8f68d6c@nixpkgs.nixlore.dev>
References: <352267@nixpkgs.nixlore.dev> <352267.patch.fb8fc8f68d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352267#discussion_r1831478946
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -283,6 +283,27 @@ in
> [...]
> +          options = {
> +            password = lib.mkOption {
> +              type = lib.types.str;
> +              description = ''
> +              Rcon server password (warning, this password will be visible in the nix store)
> +              '';
> +            };
> +            bind_address = lib.mkOption {

```suggestion
            bindAddress = lib.mkOption {
```
per https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax "use lowerCamelCase for variable names"
