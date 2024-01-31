From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 4.8.1 -> 4.9.4, build from source, rename package
Date: Wed, 31 Jan 2024 02:13:28 +0000
Message-ID: <279795.rc1472223983@nixpkgs.nixlore.dev>
In-Reply-To: <279795.patch.a391b6ba1449@nixpkgs.nixlore.dev>
References: <279795@nixpkgs.nixlore.dev> <279795.patch.a391b6ba1449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279795#discussion_r1472223983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/JannisX11/blockbench/releases/tag/${src.rev}";
> +    description = "Low-poly 3D modeling and animation software";
> +    homepage = "https://blockbench.net/";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "blockbench";
> +    maintainers = with lib.maintainers; [ ckie tomasajt ];
> +    inherit (electron.meta) platforms;

```suggestion
```
