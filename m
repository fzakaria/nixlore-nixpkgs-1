From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.flowmc: init at 0.3.4
Date: Wed, 10 Jul 2024 16:07:22 +0000
Message-ID: <326141.rc1672594198@nixpkgs.nixlore.dev>
In-Reply-To: <326141.patch.e0ce73daf070@nixpkgs.nixlore.dev>
References: <326141@nixpkgs.nixlore.dev> <326141.patch.e0ce73daf070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326141#discussion_r1672594198
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flowmc/default.nix b/pkgs/development/python-modules/flowmc/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "flowMC";
> +    rev = "refs/tags/flowMC-${version}";
> +    hash = "sha256-unvbNs0AOzW4OI+9y6KxoBC5yEjEz+q0PZblQLXCC/Y=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
