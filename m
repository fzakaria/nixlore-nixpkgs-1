From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Wed, 10 Jan 2024 08:11:44 +0000
Message-ID: <279879.rc1447019690@nixpkgs.nixlore.dev>
In-Reply-To: <279879.rc1446835591@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev> <279879.rc1446835591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#discussion_r1447019690
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-easyconfig/default.nix b/pkgs/development/python-modules/python-easyconfig/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    # TypeError: load() missing 1 required positional argument: 'Loader'
> +    "test_valid_yaml_mapping"
> +    "test_valid_yaml_mapping_from_envvar"
> +  ];

Done.
