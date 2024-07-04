From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add iroh service
Date: Thu, 04 Jul 2024 23:38:53 +0000
Message-ID: <324648.rc1666108820@nixpkgs.nixlore.dev>
In-Reply-To: <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
References: <324648@nixpkgs.nixlore.dev> <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324648#discussion_r1666108820
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
> @@ -0,0 +1,275 @@
> [...]
> +  cfg = config.services.iroh;
> +
> +  # Default listening port.
> +  listenPort = 11204;
> +  # Default RPC port.
> +  rpcPort = 1337;
> +  # Default metrics port. With a value of -1 serving metrics is disabled.
> +  metricsPort = -1;

no need to set these values here, you can just set them in `default` values below and reference them elsewhere as needed
