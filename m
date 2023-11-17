From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.virt-firmware: init at 23.10
Date: Fri, 17 Nov 2023 02:10:55 +0000
Message-ID: <267914.rc1396593029@nixpkgs.nixlore.dev>
In-Reply-To: <267914.patch.3a2550adbf1c@nixpkgs.nixlore.dev>
References: <267914@nixpkgs.nixlore.dev> <267914.patch.3a2550adbf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267914#discussion_r1396593029
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virt-firmware/default.nix b/pkgs/development/python-modules/virt-firmware/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    cryptography
> +    pefile
> +  ];
> +

Can we enable tests with pytestCheckHook and pythonImportsCheck?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
