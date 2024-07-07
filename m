From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Sun, 07 Jul 2024 12:57:15 +0000
Message-ID: <324894.rc1667688736@nixpkgs.nixlore.dev>
In-Reply-To: <324894.patch.859f3466f867@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.patch.859f3466f867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1667688736
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/undetected-chromedriver/default.nix b/pkgs/development/python-modules/undetected-chromedriver/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ultrafunkamsterdam";
> +    repo = "undetected-chromedriver";
> +    rev = "0aa5fbe252370b4cb2b95526add445392cad27ba";
> +    hash = "sha256-Qe+GrsUPnhjJMDgjdUCloapjj0ggFlm/Dr42WLcmb1o=";
> +  };
> +
> +  build-system = with python3.pkgs; [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
