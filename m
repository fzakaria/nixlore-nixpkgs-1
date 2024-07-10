From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.flowmc: init at 0.3.4
Date: Wed, 10 Jul 2024 16:06:53 +0000
Message-ID: <326141.rc1672593408@nixpkgs.nixlore.dev>
In-Reply-To: <326141.patch.ab43e16f7d45@nixpkgs.nixlore.dev>
References: <326141@nixpkgs.nixlore.dev> <326141.patch.ab43e16f7d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326141#discussion_r1672593408
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/evosax/default.nix b/pkgs/development/python-modules/evosax/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    repo = "evosax";
> +    rev = "refs/tags/v.${version}";
> +    hash = "sha256-v8wRiWZlJPF9pIXocQ6/caHl1W4QBNjkmuImJ6MAueo=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
