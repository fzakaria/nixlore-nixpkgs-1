From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unicodeit: init at 0.7.5
Date: Fri, 13 Sep 2024 01:40:19 +0000
Message-ID: <341370.rc1758029046@nixpkgs.nixlore.dev>
In-Reply-To: <341370.patch.ecc374f1c892@nixpkgs.nixlore.dev>
References: <341370@nixpkgs.nixlore.dev> <341370.patch.ecc374f1c892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341370#discussion_r1758029046
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicodeit/default.nix b/pkgs/development/python-modules/unicodeit/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  build-system = [ setuptools ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [
> +    "unicodeit"
> +    "unicodeit.cli"
> +  ];
> +

Could you enable tests with `pytestCheckHook`?
