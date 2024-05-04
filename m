From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add `registries` option
Date: Sat, 04 May 2024 20:11:41 +0000
Message-ID: <292023.rc1590118096@nixpkgs.nixlore.dev>
In-Reply-To: <292023.patch.2dd814b2d0fc@nixpkgs.nixlore.dev>
References: <292023@nixpkgs.nixlore.dev> <292023.patch.2dd814b2d0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292023#discussion_r1590118096
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -114,6 +115,26 @@ in
> [...]
> +          tls = {
> +            cert_file = ./path;
> +            key_file = ./path;
> +            ca_file = ./path;
> +          };
> +        };
> +      };
> +      description = lib.mdDoc "[Private registry configuration](https://docs.k3s.io/installation/private-registry).";

```suggestion
      description = "[Private registry configuration](https://docs.k3s.io/installation/private-registry).";
```

It's no longer necessary to use `lib.mdDoc`

> trace: warning: lib.mdDoc will be removed from nixpkgs in 24.11. Option descriptions are now in Markdown by default; you can remove any remaining uses of lib.mdDoc.
