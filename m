From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwaylandvideobridge: init at 0.2
Date: Mon, 16 Oct 2023 01:21:19 +0000
Message-ID: <261302.rc1360005569@nixpkgs.nixlore.dev>
In-Reply-To: <261302.patch.8bd1f2dbb3a1@nixpkgs.nixlore.dev>
References: <261302@nixpkgs.nixlore.dev> <261302.patch.8bd1f2dbb3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261302#discussion_r1360005569
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/xwaylandvideobridge/default.nix b/pkgs/tools/wayland/xwaylandvideobridge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    hash = "sha256-79Z4BH7C85ZF+1Zivs3bTey7IdUnaDKhvZxzL6sDqUs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    pkg-config
> +    qt5.wrapQtAppsHook

```suggestion
    wrapQtAppsHook
```
