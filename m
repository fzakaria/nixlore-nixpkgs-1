From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:02:43 +0000
Message-ID: <386013.rc1976404514@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.f1d9a2c9d5ee@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.f1d9a2c9d5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976404514
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anonymizeip/default.nix b/pkgs/development/python-modules/anonymizeip/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-54q2R14Pdnw4FAmBufeq5NozsqC7C4W6QQPcjTSkM48=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "anonymizeip" ];
> +

`nativeCheckInputs = [ pytestCheckHook ]`;

The package has tests
