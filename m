From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Tue, 28 May 2024 08:50:04 +0000
Message-ID: <310073.rc1616846496@nixpkgs.nixlore.dev>
In-Reply-To: <310073.patch.8dce7dafcf03@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev> <310073.patch.8dce7dafcf03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1616846496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20954,11 +20954,15 @@ with pkgs;
>    };
>  
>    glfw = glfw3;
> -  glfw-wayland-minecraft = callPackage ../development/libraries/glfw/3.x-wayland-minecraft.nix {};
> +  glfw-minecraft = glfw3-minecraft;

```suggestion
```

I think we already have enough aliasing and we don't necessarily want to add more 😅
