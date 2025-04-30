From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Wed, 30 Apr 2025 07:51:46 +0000
Message-ID: <354032.rc2068091713@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2068091713
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/relay.nix b/nixos/modules/services/networking/netbird/relay.nix
> @@ -0,0 +1,123 @@
> [...]
> +        }
> +      '';
> +
> +      description = ''
> +        An attribute set that will be set as the environment for the process.
> +        Used for runtime configuration.
> +        The exact values sadly aren't documented anywhere.
> +        A starting point when searching for valid values is this [source file](https://github.com/netbirdio/netbird/blob/main/relay/cmd/root.go)

```suggestion
        A starting point when searching for valid values is this [source file](https://github.com/netbirdio/netbird/blob/main/relay/cmd/root.go).
```
