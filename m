From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remarshal_0_17: init at 0.17.1; pkgs.formats.yaml_1_1: rename from pkgs.formats.yaml
Date: Thu, 14 Nov 2024 02:17:32 +0000
Message-ID: <354687.rc1841464546@nixpkgs.nixlore.dev>
In-Reply-To: <354687.rc1841399083@nixpkgs.nixlore.dev>
References: <354687@nixpkgs.nixlore.dev> <354687.rc1841399083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354687#discussion_r1841464546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarshal_0_17/package.nix b/pkgs/by-name/re/remarshal_0_17/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ruamel-yaml
> +    tomlkit
> +    u-msgpack-python
> +  ];
> +
> +  nativeCheckInputs = [ pythonPackages.pytestCheckHook ];
> +
> +  passthru.updateScript = throw "This package is pinned to 0.17.1 for YAML 1.1 support";

Sure! Can you send a PR to follow up?
