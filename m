From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.loompy: init at 3.0.7
Date: Tue, 24 Sep 2024 01:10:42 +0000
Message-ID: <344042.rc1772403249@nixpkgs.nixlore.dev>
In-Reply-To: <344042.patch.857db009bc4a@nixpkgs.nixlore.dev>
References: <344042@nixpkgs.nixlore.dev> <344042.patch.857db009bc4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344042#discussion_r1772403249
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loompy/default.nix b/pkgs/development/python-modules/loompy/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      h5py
> +      numpy
> +      scipy
> +      numba
> +      click
> +      numpy-groupies
> +    ];
> +

Could you add `pythonImportsCheck`?

> pythonImportsCheck is set. This is still a good smoke test even if pytestCheckHook is set.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
