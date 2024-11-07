From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Thu, 07 Nov 2024 13:03:14 +0000
Message-ID: <353086.rc1832646222@nixpkgs.nixlore.dev>
In-Reply-To: <353086.patch.1bae375e38b8@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.patch.1bae375e38b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1832646222
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    setuptools
> +  ];
> +
> +  buildInputs = [
> +    sqlcipher
> +    openssl
> +  ];
> +

Could you enable tests with `pythonImportsCheck` and `pytestCheckHook`?

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
