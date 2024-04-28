From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.quantile-forest: init at 1.3.4
Date: Sun, 28 Apr 2024 09:43:29 +0000
Message-ID: <298571.rc1582072463@nixpkgs.nixlore.dev>
In-Reply-To: <298571.patch.600500636510@nixpkgs.nixlore.dev>
References: <298571@nixpkgs.nixlore.dev> <298571.patch.600500636510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298571#discussion_r1582072463
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quantile-forest/default.nix b/pkgs/development/python-modules/quantile-forest/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "quantile-forest";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-hzLJq0y+qjc48PfHW3i73x9safGOy0V1HEQ5WR8IXpI=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    cython_3

```suggestion
    cython
```
`cython` should refer to cython 3 now.
