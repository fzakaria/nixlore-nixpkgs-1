From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 13:11:22 +0000
Message-ID: <283768.rc1469571795@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469571795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,787 @@
> [...]
> +        type = with lib.types; port;
> +        default = 10;
> +
> +        description = lib.mdDoc ''
> +          Number of Netmaker networks to open up firewall for:
> +          > Netmaker needs one port per network, starting with 51821,
> +          > so open up a range depending on the number of networks
> +          > you plan on having. For instance, 51821-51830.

```suggestion
          Number of Netmaker networks to open up firewall for.

          Netmaker needs one port per network, starting with 51821,
          so open up a range depending on the number of networks you plan on having.
          For instance, 51821-51830.
```
