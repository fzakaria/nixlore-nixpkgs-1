From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrading beanhub-cli
Date: Fri, 31 Jan 2025 00:15:37 +0000
Message-ID: <375145.rc1936488897@nixpkgs.nixlore.dev>
In-Reply-To: <375145.patch.016500167803@nixpkgs.nixlore.dev>
References: <375145@nixpkgs.nixlore.dev> <375145.patch.016500167803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375145#discussion_r1936488897
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
> @@ -55,12 +71,35 @@ buildPythonPackage rec {
> [...]
> +      cryptography
> +      httpx
> +      pynacl
> +      python-dateutil
> +      tomli
> +      tomli-w
> +    ];
> +    all = login ++ connect;

```suggestion
```
