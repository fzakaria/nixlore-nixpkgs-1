From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add passthru.tests
Date: Wed, 24 Jan 2024 07:11:43 +0000
Message-ID: <283368.rc1464408038@nixpkgs.nixlore.dev>
In-Reply-To: <283368.patch.a04e0bd8a84a@nixpkgs.nixlore.dev>
References: <283368@nixpkgs.nixlore.dev> <283368.patch.a04e0bd8a84a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283368#discussion_r1464408038
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -1,4 +1,15 @@
> [...]
> +, iptables
> +, shadow
> +, procps
> +, nixosTests
> +}:
>  
>  let
>    version = "1.58.0";

We would need a rebase since 1.58.2 is merged:
- https://github.com/NixOS/nixpkgs/pull/283357
