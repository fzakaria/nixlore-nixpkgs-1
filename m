From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ilcli: init at 0.3.2
Date: Sat, 17 Aug 2024 10:54:26 +0000
Message-ID: <335183.rc1720757408@nixpkgs.nixlore.dev>
In-Reply-To: <335183.patch.787fa4de8899@nixpkgs.nixlore.dev>
References: <335183@nixpkgs.nixlore.dev> <335183.patch.787fa4de8899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335183#discussion_r1720757408
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ilcli/default.nix b/pkgs/development/python-modules/ilcli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "2c033240a18603dd99c2dd8f6185ad0f0169c8c7";
> +    hash = "sha256-6aLkzpeS1xeIbTwFFIT7V1KWOaFLLq3opjIxnUuXOBE=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];

```suggestion
  build-system = [ setuptools ];
```
