From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obsidian: fix wayland support
Date: Sun, 25 Feb 2024 17:11:01 +0000
Message-ID: <284971.rc1501861084@nixpkgs.nixlore.dev>
In-Reply-To: <284971.patch.70a1b11e20d6@nixpkgs.nixlore.dev>
References: <284971@nixpkgs.nixlore.dev> <284971.patch.70a1b11e20d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284971#discussion_r1501861084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -28,6 +28,10 @@ let
>      hash = if stdenv.isDarwin then "sha256-AXjzQwZxyRaI8mMU2EsNK0fRcXS7UNNBWPXeJzgomlY=" else "sha256-F7nqWOeBGGSmSVNTpcx3lHRejSjNeM2BBqS9tsasTvg=";
>    };
>  
> +  runtimeLibs = lib.makeLibraryPath [
> +    libglvnd
> +  ];
> +

```suggestion
```
