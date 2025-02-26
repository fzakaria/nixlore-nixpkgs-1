From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/headscale: test dns records config
Date: Wed, 26 Feb 2025 18:19:16 +0000
Message-ID: <384749.rc1972119785@nixpkgs.nixlore.dev>
In-Reply-To: <384749@nixpkgs.nixlore.dev>
References: <384749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384749#discussion_r1972119785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -337,6 +337,62 @@ in
> [...]
> +                  };
> +                in
> +                lib.mkOption {
> +                  type = lib.types.listOf (lib.types.submodule record);
> +                  default = [ ];
> +                  description = ''
> +                    Extra DNS records
> +                    so far only A and AAAA records are supported (on the tailscale side)

```suggestion
                    Extra DNS records
                    So far only A and AAAA records are supported (on the tailscale side).
```
