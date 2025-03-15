From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyquerylist: init at 0-unstable-2025-03-03
Date: Sat, 15 Mar 2025 17:30:13 +0000
Message-ID: <382170.rc1997109362@nixpkgs.nixlore.dev>
In-Reply-To: <382170.rc1997067432@nixpkgs.nixlore.dev>
References: <382170@nixpkgs.nixlore.dev> <382170.rc1997067432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382170#discussion_r1997109362
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyquerylist/default.nix b/pkgs/development/python-modules/pyquerylist/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "pyquerylist" ];
> +
> +  nativeCheckInputs = [
> +    coverage
> +    flake8
> +    pytest

No, just `pyest` (since `pytestCheckHook` implies it)
