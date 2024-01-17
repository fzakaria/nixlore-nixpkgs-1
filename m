From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Wed, 17 Jan 2024 00:03:57 +0000
Message-ID: <275730.rc1454230201@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1454230201
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,79 @@
> [...]
> +            bootstrap_ip = "76.76.2.11";
> +            endpoint = "p2.freedns.controld.com";
> +            name = "Control D - No Ads";
> +            timeout = 3000;
> +            type = "doq";
> +          };
> +        };
> +      };

These upstreams strike me as odd defaults for nixos to promote. Could this config perhaps be changed into the example? The commented link to the upstream default_config could be moved into the `description` for the user to view and reference themselves.
