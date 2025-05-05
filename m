From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: support fetching helm charts from OCI registries
Date: Mon, 05 May 2025 18:32:36 +0000
Message-ID: <404328.rc2073967121@nixpkgs.nixlore.dev>
In-Reply-To: <404328.rc2073935647@nixpkgs.nixlore.dev>
References: <404328@nixpkgs.nixlore.dev> <404328.rc2073935647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404328#discussion_r2073967121
X-GitHub-Login: superherointj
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

The URL no. I see URL errors as 404. I reviewed code wise. The usual tests are running fine for me.
Which kind of problem you are having? Tests run but you have some failure?

I understand this feature doesn't have tests yet for it. But I mean, breakage of K3s generally.
