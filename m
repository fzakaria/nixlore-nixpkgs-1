From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 21:30:18 +0000
Message-ID: <408421.rc2119601787@nixpkgs.nixlore.dev>
In-Reply-To: <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119601787
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsnet/package.nix b/pkgs/by-name/ds/dsnet/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-w"
> +    "-s"
> +    "-X github.com/naggie/dsnet.VERSION=${finalAttrs.version}"
> +    "-X github.com/naggie/dsnet.GIT_COMMIT=v${finalAttrs.src.tag}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Fast command to manage a centralised wireguard VPN. Think wg-quick but quicker: key generation + address allocation";

Descriptions should not have any punctuation and should be one sentence only. If more text is truly warranted, use `longDescription` instead

```suggestion
    description = "Fast command to manage a centralised Wireguard VPN";
```
