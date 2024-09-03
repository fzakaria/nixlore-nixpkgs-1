From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 03 Sep 2024 21:34:33 +0000
Message-ID: <332699.rc1742719666@nixpkgs.nixlore.dev>
In-Reply-To: <332699.r2278539735@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.r2278539735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1742719666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/exchange.nix b/nixos/modules/services/taler/exchange.nix
> @@ -0,0 +1,184 @@
> [...]
> +        FEE_REFRESH = KUDOS:0
> +        FEE_REFUND = KUDOS:0
> +        RSA_KEYSIZE = 2048
> +        CIPHER = RSA
> +      '';
> +      description = ''
> +        This option configures the cash denomination for the coins that the exchange offers.
> +        For more information, consult the docs: https://docs.taler.net/taler-exchange-manual.html#coins-denomination-keys

```suggestion
        For more information consult the [upstream docs](https://docs.taler.net/taler-exchange-manual.html#coins-denomination-keys).
```
