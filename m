From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycastr: init at 0.9.18
Date: Sat, 06 Jul 2024 17:57:57 +0000
Message-ID: <323232.rc1667400543@nixpkgs.nixlore.dev>
In-Reply-To: <323232.patch.413b10edb0ea@nixpkgs.nixlore.dev>
References: <323232@nixpkgs.nixlore.dev> <323232.patch.413b10edb0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323232#discussion_r1667400543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycastr/package.nix b/pkgs/by-name/ke/keycastr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/keycastr/keycastr";
> +    description = "Open-source keystroke visualizer";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.darwin;
> +    maintainers = with lib.maintainers; [ matteopacini ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    hydraPlatforms = [ ];

```suggestion
```
The license should reflect if we can redistribute it or not.
