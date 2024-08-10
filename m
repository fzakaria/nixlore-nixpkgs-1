From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.json-repair: init at 0.27.0, python312Packages.graphrag: 0.2.0 -> 0.2.2
Date: Sat, 10 Aug 2024 02:34:07 +0000
Message-ID: <332625.rc1712496863@nixpkgs.nixlore.dev>
In-Reply-To: <332625.patch.85f478341b1c@nixpkgs.nixlore.dev>
References: <332625@nixpkgs.nixlore.dev> <332625.patch.85f478341b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332625#discussion_r1712496863
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-repair/default.nix b/pkgs/development/python-modules/json-repair/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "mangiucugna";
> +    repo = "json_repair";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-s28p7fmrQwZTiWJnTQjjR4vABNOaiW2ngkyfHgOzczQ=";
> +  };
> +
> +  build-system = [ setuptools ];
> +

Could you add `pythonImportsCheck` for a smoke test?

> pythonImportsCheck is set. This is still a good smoke test even if pytestCheckHook is set.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-contributing
