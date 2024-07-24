From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nlpo3: init at 1.3.0
Date: Wed, 24 Jul 2024 03:28:23 +0000
Message-ID: <318279.rc1689057460@nixpkgs.nixlore.dev>
In-Reply-To: <318279.patch.7a26f140f9ec@nixpkgs.nixlore.dev>
References: <318279@nixpkgs.nixlore.dev> <318279.patch.7a26f140f9ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318279#discussion_r1689057460
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    setuptools
> +    setuptools-rust
> +    wheel
> +  ];
> +
> +  # need help with tests
> +  # test failing:
> +  # ModuleNotFoundError: No module named 'nlpo3._nlpo3_python_backend'

I'd assume you've not packaged it correctly. It's here: https://github.com/PyThaiNLP/nlpo3/blob/658b9533385a01a8fe5a42bf37b0346c72afd93a/nlpo3-python/Cargo.toml#L11
