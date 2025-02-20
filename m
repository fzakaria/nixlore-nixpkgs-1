From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zebrafy: init at 1.2.2
Date: Thu, 20 Feb 2025 03:28:43 +0000
Message-ID: <383543.rc1962806443@nixpkgs.nixlore.dev>
In-Reply-To: <383543.patch.b2345d6680fc@nixpkgs.nixlore.dev>
References: <383543@nixpkgs.nixlore.dev> <383543.patch.b2345d6680fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383543#discussion_r1962806443
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zebrafy/default.nix b/pkgs/development/python-modules/zebrafy/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pillow
> +    pypdfium2
> +  ];
> +
> +  pythonImportsCheck = [ "zebrafy" ];
> +
> +  nativeCheckInputs = [
> +    pytest-cov

```suggestion
    pytest-cov-stub
    pytestCheckHook
```
