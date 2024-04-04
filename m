From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip: add rule-set
Date: Thu, 04 Apr 2024 11:04:03 +0000
Message-ID: <300867.rc1551463856@nixpkgs.nixlore.dev>
In-Reply-To: <300867.rc1547471008@nixpkgs.nixlore.dev>
References: <300867@nixpkgs.nixlore.dev> <300867.rc1547471008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300867#discussion_r1551463856
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/sing-geoip/default.nix b/pkgs/data/misc/sing-geoip/default.nix
> @@ -8,16 +8,21 @@
> [...]
> -      hash = "sha256-Zm+5N/37hoHpH/TLNJrHeaBXI8G1jEpM1jz6Um8edNE=";
> +      hash = "sha256-nIrbiECK25GyuPEFqMvPdZUShC2JC1NI60Y10SsoWyY=";
>      };
>  
> -    vendorHash = "sha256-ejXAdsJwXhqet+Ca+pDLWwu0gex79VcIxW6rmhRnbTQ=";
> +    vendorHash = "sha256-WH0eMg06qCiVcy4H+vBtYrmLMA2KJRCPGXiEnatW+LU=";
> +
> +    patchPhase = ''

The go script is only for building the data in the CI. I patch it to build the data locally. I don't think it makes sense to open a PR to change the purpose of the script.
