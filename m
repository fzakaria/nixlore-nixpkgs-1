From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: support fetching helm charts from OCI registries
Date: Mon, 05 May 2025 18:11:10 +0000
Message-ID: <404328.rc2073935647@nixpkgs.nixlore.dev>
In-Reply-To: <404328.patch.f5efa59ad1e3@nixpkgs.nixlore.dev>
References: <404328@nixpkgs.nixlore.dev> <404328.patch.f5efa59ad1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404328#discussion_r2073935647
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -724,7 +732,11 @@ in
>                };
>              };
>            };
> -
> +          nginx = {
> +            repo = "oci://registry-1.docker.io/bitnamicharts/nginx";

@superherointj Did you tested this by chance? The only cluster I got is not running unstable.
