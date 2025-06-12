From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mbzero: init at 0.4
Date: Thu, 12 Jun 2025 10:58:53 +0000
Message-ID: <365120.rc2142358460@nixpkgs.nixlore.dev>
In-Reply-To: <365120.rc2141320355@nixpkgs.nixlore.dev>
References: <365120@nixpkgs.nixlore.dev> <365120.rc2141320355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365120#discussion_r2142358460
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mbzero/default.nix b/pkgs/development/python-modules/mbzero/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [
> +    requests
> +    requests-oauthlib
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonImportsCheckHook

https://nixos.org/manual/nixpkgs/unstable/#handling-dependencies

the manual says its:
```nix
pythonImportsCheck = [ "mbzero" ];
```
