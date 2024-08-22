From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli-extensions.ssh: init at 2.0.5
Date: Thu, 22 Aug 2024 14:11:19 +0000
Message-ID: <335987.rc1727139710@nixpkgs.nixlore.dev>
In-Reply-To: <335987.patch.6b4c53fe0f97@nixpkgs.nixlore.dev>
References: <335987@nixpkgs.nixlore.dev> <335987.patch.6b4c53fe0f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335987#discussion_r1727139710
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oschmod/default.nix b/pkgs/development/python-modules/oschmod/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-vsmSFvMWFe5lOypch8rPtOS2GEwOn3HaGGMA2srpdPM=";
> +  };
> +  build-system = [ setuptools ];
> +

Could you please enable tests with `pytestCheckHook` and `pythonImportsCheck` later?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
