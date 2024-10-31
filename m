From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gower: init at 0.1.2
Date: Thu, 31 Oct 2024 15:05:37 +0000
Message-ID: <350747.rc1824639269@nixpkgs.nixlore.dev>
In-Reply-To: <350747.patch.0af8b18cef1a@nixpkgs.nixlore.dev>
References: <350747@nixpkgs.nixlore.dev> <350747.patch.0af8b18cef1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350747#discussion_r1824639269
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gower/default.nix b/pkgs/development/python-modules/gower/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "gower" ];
> +
> +  dependencies = [
> +    setuptools
> +    scipy
> +    pandas
> +  ];
> +

Could you enable tests with `pytestCheckHook`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
