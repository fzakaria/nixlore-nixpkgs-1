From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Mon, 13 Oct 2025 09:33:59 +0000
Message-ID: <341129.rc2425711363@nixpkgs.nixlore.dev>
In-Reply-To: <341129.rc2424111744@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.rc2424111744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2425711363
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,23 +1,107 @@
> [...]
> +            "xen-netfront"
> +            "xen-pcifront"
> +            "xen-scsifront"
> +            "xen-balloon"
> +            "xen-hcd"
> +            "xenfs"
> +          ];
> +        };

Removed `xen-baloon` and aligned to the underscore nomenclature for modules.
