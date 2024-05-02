From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.phunspell: init at 0.1.6
Date: Thu, 02 May 2024 05:35:14 +0000
Message-ID: <308344.rc1587084338@nixpkgs.nixlore.dev>
In-Reply-To: <308344.patch.a3897417a42b@nixpkgs.nixlore.dev>
References: <308344@nixpkgs.nixlore.dev> <308344.patch.a3897417a42b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308344#discussion_r1587084338
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phunspell/default.nix b/pkgs/development/python-modules/phunspell/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      hash = "sha256-uEgMKqtvBn+/xE7Qp2sMpoADm0+NnuCDKA8UEBo/2uA=";
> +    })
> +  ];
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ spylls ];
> +

Could you add `pythonImportsCheck` for a simple check?
