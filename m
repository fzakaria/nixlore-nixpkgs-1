From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwaylandvideobridge: init at 0.2
Date: Mon, 16 Oct 2023 01:25:10 +0000
Message-ID: <261302.rc1360006929@nixpkgs.nixlore.dev>
In-Reply-To: <261302.patch.8bd1f2dbb3a1@nixpkgs.nixlore.dev>
References: <261302@nixpkgs.nixlore.dev> <261302.patch.8bd1f2dbb3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261302#discussion_r1360006929
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27497,6 +27497,8 @@ with pkgs;
>  
>    xwayland = callPackage ../servers/x11/xorg/xwayland.nix { };
>  
> +  xwaylandvideobridge = callPackage ../tools/wayland/xwaylandvideobridge { };

```suggestion
  xwaylandvideobridge = qt5.callPackage ../tools/wayland/xwaylandvideobridge { };
```
