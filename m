From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-openrouter: add acruru as maintainer
Date: Wed, 09 Apr 2025 16:39:32 +0000
Message-ID: <393231.rc2035749015@nixpkgs.nixlore.dev>
In-Reply-To: <393231.patch.7fe7b58fdcfa@nixpkgs.nixlore.dev>
References: <393231@nixpkgs.nixlore.dev> <393231.patch.7fe7b58fdcfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393231#discussion_r2035749015
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-openrouter/default.nix b/pkgs/development/python-modules/llm-openrouter/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pytestCheckHook
> +    inline-snapshot
> +    pytest-recording
> +  ];
> +
> +  pythonImportsCheck = [ "llm_openrouter" ];
> +
> +  passthru.updateScript = nix-update-script { };

All `buildPythonPackage` have a default `updateScript`, so this isn't needed but probably harmless otherwise.
