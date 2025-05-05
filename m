From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: support fetching helm charts from OCI registries
Date: Mon, 05 May 2025 20:03:08 +0000
Message-ID: <404328.rc2074110050@nixpkgs.nixlore.dev>
In-Reply-To: <404328.rc2073935647@nixpkgs.nixlore.dev>
References: <404328@nixpkgs.nixlore.dev> <404328.rc2073935647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404328#discussion_r2074110050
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

No problem. Just tried to offload testing of k3s to you because I don't have any real world environment to test it and I wasn't sure what your approval covers testing wise.
