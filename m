From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygreat: 2019.5.1.dev0 -> 2024.0.2
Date: Mon, 04 Nov 2024 13:42:54 +0000
Message-ID: <353406.rc1827754326@nixpkgs.nixlore.dev>
In-Reply-To: <353406.patch.345b20f15fcc@nixpkgs.nixlore.dev>
References: <353406@nixpkgs.nixlore.dev> <353406.patch.345b20f15fcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353406#discussion_r1827754326
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygreat/default.nix b/pkgs/development/python-modules/pygreat/default.nix
> @@ -1,41 +1,52 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +

```suggestion
```
We don't need explicitly add `pythonRelaxDepsHook` anymore.
