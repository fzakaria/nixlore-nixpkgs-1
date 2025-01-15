From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Wed, 15 Jan 2025 16:56:49 +0000
Message-ID: <373563.rc1917025006@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1914681923@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1914681923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1917025006
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-bloom/default.nix b/pkgs/development/python-modules/eth-bloom/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hypothesis
> +    pytestCheckHook
> +    pytest-xdist
> +  ] ++ eth-hash.optional-dependencies.pycryptodome;
> +
> +  pythonImportsCheck = [ "eth_bloom" ];
> +
> +  disabledTests = [ "test_install_local_wheel" ];

done
