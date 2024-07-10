From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.flowmc: init at 0.3.4
Date: Wed, 10 Jul 2024 16:06:24 +0000
Message-ID: <326141.rc1672592494@nixpkgs.nixlore.dev>
In-Reply-To: <326141.patch.caccd8a8b2cd@nixpkgs.nixlore.dev>
References: <326141@nixpkgs.nixlore.dev> <326141.patch.caccd8a8b2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326141#discussion_r1672592494
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/corner/default.nix b/pkgs/development/python-modules/corner/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-MYos01YCSUwivymSE2hbjV7eKXfaMqG89koD2CWZjcQ=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +    wheel

```suggestion
```
