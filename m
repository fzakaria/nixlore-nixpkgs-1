From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.kalshi-python: init at 2.0.0
Date: Tue, 29 Oct 2024 09:50:41 +0000
Message-ID: <352048.rc1820463243@nixpkgs.nixlore.dev>
In-Reply-To: <352048.patch.37ce0679d901@nixpkgs.nixlore.dev>
References: <352048@nixpkgs.nixlore.dev> <352048.patch.37ce0679d901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352048#discussion_r1820463243
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kalshi-python/default.nix b/pkgs/development/python-modules/kalshi-python/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    python-dateutil
> +    six
> +  ];
> +
> +  build-system = [ setuptools ];
> +
> +  meta = {
> +    description = "This library is the official python SDK for algorithmic trading on Kalshi.";

```suggestion
    description = "Official python SDK for algorithmic trading on Kalshi";
```
see https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
