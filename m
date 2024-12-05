From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Thu, 05 Dec 2024 14:06:07 +0000
Message-ID: <356174.rc1871446910@nixpkgs.nixlore.dev>
In-Reply-To: <356174@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r1871446910
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kubernetes-validate/default.nix b/pkgs/development/python-modules/kubernetes-validate/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    flake8
> +    pytestCheckHook
> +    pep8-naming
> +    tox
> +    wheel

```suggestion
    pytestCheckHook
```
We don't need to run linter or similar since we test to see if it works.
