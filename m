From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 1.3.9 -> 1.3.14; moonlight: improved stuff and fixed updating
Date: Mon, 14 Apr 2025 20:58:28 +0000
Message-ID: <389945.rc2042917661@nixpkgs.nixlore.dev>
In-Reply-To: <389945.patch.3d6298f1db79@nixpkgs.nixlore.dev>
References: <389945@nixpkgs.nixlore.dev> <389945.patch.3d6298f1db79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389945#discussion_r2042917661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
> @@ -1,34 +1,43 @@
> [...]
> +    hash = "sha256-4847SrchEPDB9CEZME64E41adIygA/pkoQyRGXNymq0=";
>    };
>  
> -  nativeBuildInputs = [
> -    nodejs
> -    pnpm_9.configHook
> -  ];
> +  nativeBuildInputs = [ pnpm_10.configHook ];

```suggestion
  nativeBuildInputs = [
    nodejs_22
    pnpm_10.configHook
  ];
```

```
moonlight> Finished pnpmConfigHook
moonlight> Running phase: buildPhase
moonlight>
moonlight> > moonlight@1.3.12 build /build/source
moonlight> > node build.mjs
moonlight>
moonlight> sh: line 1: node: command not found
moonlight>  ELIFECYCLE  Command failed.
```
