From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.deepdiff: 7.0.1 -> 8.0.1
Date: Wed, 16 Oct 2024 01:00:28 +0000
Message-ID: <348567.rc1802182645@nixpkgs.nixlore.dev>
In-Reply-To: <348567.patch.f5b67283e784@nixpkgs.nixlore.dev>
References: <348567@nixpkgs.nixlore.dev> <348567.patch.f5b67283e784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348567#discussion_r1802182645
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orderly-set/default.nix b/pkgs/development/python-modules/orderly-set/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "orderly_set"
> +  ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    mypy

```suggestion
```
For the same reason, there is no need for static analysis.
