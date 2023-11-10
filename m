From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.tinygrad: init at 0.7.0
Date: Fri, 10 Nov 2023 09:58:49 +0000
Message-ID: <265216.rc1389185033@nixpkgs.nixlore.dev>
In-Reply-To: <265216.patch.6865c3bc5565@nixpkgs.nixlore.dev>
References: <265216@nixpkgs.nixlore.dev> <265216.patch.6865c3bc5565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265216#discussion_r1389185033
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  pythonImportsCheck = [ "tinygrad" ];
> +

Please enable tests.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
