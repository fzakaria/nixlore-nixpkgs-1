From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.genson: init at 1.3.0
Date: Sat, 17 Aug 2024 10:02:29 +0000
Message-ID: <335221.rc1720751350@nixpkgs.nixlore.dev>
In-Reply-To: <335221.patch.7f6ba9f71c47@nixpkgs.nixlore.dev>
References: <335221@nixpkgs.nixlore.dev> <335221.patch.7f6ba9f71c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335221#discussion_r1720751350
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    jsonschema
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # Currently it's not possible to run the tests
> +  # ModuleNotFoundError: No module named 'genson.schema'
> +  doCheck = false;

`schema` exists [here](https://github.com/wolverdude/GenSON/tree/v1.3.0/genson), so if it is not found, it is probably not packaged correctly.
