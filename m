From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 13:06:46 +0000
Message-ID: <283768.rc1469566770@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469566770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,787 @@
> [...]
> +
> +    config = lib.mkOption {
> +      type = with lib.types; anything;
> +      description = lib.mdDoc ''
> +        Content of Netmaker configuration file.
> +
> +        see for more information:
> +        - https://github.com/gravitl/netmaker/blob/dc8f9b1bc74d262669bf96fab5f0e545f5906432/config/config.go

```suggestion
        <https://github.com/gravitl/netmaker/blob/dc8f9b1bc74d262669bf96fab5f0e545f5906432/config/config.go>
```
should we code the version of the package into the url instead?
