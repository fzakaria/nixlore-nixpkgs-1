From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcipy: init at 0.6.0
Date: Thu, 07 Nov 2024 13:31:51 +0000
Message-ID: <341906.rc1832686842@nixpkgs.nixlore.dev>
In-Reply-To: <341906.patch.aa5a815549e1@nixpkgs.nixlore.dev>
References: <341906@nixpkgs.nixlore.dev> <341906.patch.aa5a815549e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341906#discussion_r1832686842
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcipy/default.nix b/pkgs/development/python-modules/hcipy/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest
> +    pytest-cov
> +    mpmath
> +    dill
> +    flake8

```suggestion
```
We don't want to waste a resource for lint. We want to test the package for correctness, not the quality.
