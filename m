From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 13:04:00 +0000
Message-ID: <283768.rc1469563820@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469563820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,787 @@
> [...]
> +        - `ns.''${services.netmaker.domain}` - just a suggestion
> +
> +        You might want to create following DNS records at your root DNS zone registrar before applying the module:
> +
> +            api.<YOUR-DOMAIN>.         1       IN      A       <YOUR-SERVER-IP>
> +            broker.<YOUR-DOMAIN>.      1       IN      A       <YOUR-SERVER-IP>
> +            dashboard.<YOUR-DOMAIN>.   1       IN      A       <YOUR-SERVER-IP>
> +            ns.<YOUR-DOMAIN>.          1       IN      A       <YOUR-SERVER-IP>

Why not CNAMEs? Do they also work?
