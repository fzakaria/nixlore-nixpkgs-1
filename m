From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Wed, 30 Oct 2024 13:57:58 +0000
Message-ID: <350177.rc1822700853@nixpkgs.nixlore.dev>
In-Reply-To: <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1822700853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    vulkan-loader
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir --parents "$out"
> +    cp --recursive * "$out"

```suggestion
    mkdir -p "$out"
    cp -r * "$out"
```
