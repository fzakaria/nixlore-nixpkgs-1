From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip: add rule-set
Date: Tue, 02 Apr 2024 09:17:12 +0000
Message-ID: <300867.rc1547471008@nixpkgs.nixlore.dev>
In-Reply-To: <300867.patch.3536f166827d@nixpkgs.nixlore.dev>
References: <300867@nixpkgs.nixlore.dev> <300867.patch.3536f166827d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300867#discussion_r1547471008
X-GitHub-Login: Aleksanaa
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

```suggestion
    postPatch = ''
```

Can we do it in a way that doesn't seem so strange? For example, getting a patch from a PR or something like that.
