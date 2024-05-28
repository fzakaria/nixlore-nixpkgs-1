From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Tue, 28 May 2024 08:51:06 +0000
Message-ID: <310073.rc1616848031@nixpkgs.nixlore.dev>
In-Reply-To: <310073.r2082156606@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev> <310073.r2082156606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1616848031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -32,21 +31,16 @@
> [...]
> -  # Adds `glfw-wayland-minecraft` to `LD_LIBRARY_PATH`
> -  # when launched on wayland, allowing for the game to be run natively.
> -  # Make sure to enable "Use system installation of GLFW" in instance settings
> -  # for this to take effect
> -  #
> -  # Warning: This build of glfw may be unstable, and the launcher
> -  # itself can take slightly longer to start
>  , withWaylandGLFW ? false

```suggestion
```
