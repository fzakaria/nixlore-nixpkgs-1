From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homer: init 24.11.4
Date: Fri, 22 Nov 2024 13:28:52 +0000
Message-ID: <354293.rc1853916176@nixpkgs.nixlore.dev>
In-Reply-To: <354293.patch.988b26f3eef6@nixpkgs.nixlore.dev>
References: <354293@nixpkgs.nixlore.dev> <354293.patch.988b26f3eef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354293#discussion_r1853916176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    dart-sass
> +    pnpm.configHook
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export SASS_EMBEDDED_BIN_PATH="${pkgs.dart-sass}/bin/sass"

```suggestion
    export SASS_EMBEDDED_BIN_PATH="${dart-sass}/bin/sass"
```
