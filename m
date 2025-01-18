From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mpl-typst: init at 0.1.0
Date: Sat, 18 Jan 2025 13:43:38 +0000
Message-ID: <374768.rc1921067141@nixpkgs.nixlore.dev>
In-Reply-To: <374768.patch.fe5b3e767c63@nixpkgs.nixlore.dev>
References: <374768@nixpkgs.nixlore.dev> <374768.patch.fe5b3e767c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374768#discussion_r1921067141
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpl-typst/default.nix b/pkgs/development/python-modules/mpl-typst/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    matplotlib
> +    numpy

```suggestion
```
see https://github.com/daskol/mpl-typst/blob/cd019e18943bcdad8b82554e45959544c1421ca4/pyproject.toml#L36
