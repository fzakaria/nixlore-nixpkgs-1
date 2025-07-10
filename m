From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopensprinkler: init at 0.7.15, home-assistant-custom-components.hass-opensprinkler: init at 1.5.1
Date: Thu, 10 Jul 2025 12:01:02 +0000
Message-ID: <423969.rc2197525458@nixpkgs.nixlore.dev>
In-Reply-To: <423969.patch.f4352af1aa50@nixpkgs.nixlore.dev>
References: <423969@nixpkgs.nixlore.dev> <423969.patch.f4352af1aa50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423969#discussion_r2197525458
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    aiohttp
> +    backoff
> +  ];
> +
> +  pythonImportsCheck = [ "pyopensprinkler" ];

```suggestion
	nativeCheckInputs = [
		pytestCheckHook
		pytest-asyncio
	];

  pythonImportsCheck = [ "pyopensprinkler" ];
```
