From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale-derper: init
Date: Wed, 02 Oct 2024 14:08:49 +0000
Message-ID: <306533.rc1784601105@nixpkgs.nixlore.dev>
In-Reply-To: <306533.patch.d82d6897163d@nixpkgs.nixlore.dev>
References: <306533@nixpkgs.nixlore.dev> <306533.patch.d82d6897163d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306533#discussion_r1784601105
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-derper.nix b/nixos/modules/services/networking/tailscale-derper.nix
> @@ -0,0 +1,130 @@
> [...]
> +        '';
> +      };
> +
> +      verifyClients = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Wether to verify clients against a locally running tailscale daemon if they are allowed to connect to this node or not.

```suggestion
          Whether to verify clients against a locally running tailscale daemon if they are allowed to connect to this node or not.
```
